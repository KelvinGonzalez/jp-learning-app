import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:jp_learning_app/pages/grammar_rule_detail.dart';
import 'package:jp_learning_app/pages/word_detail.dart';
import 'package:jp_learning_app/utils/gemini_help_manager.dart';
import 'package:jp_learning_app/utils/settings.dart';
import 'package:jp_learning_app/utils/translate.dart';
import 'package:jp_learning_app/widgets/gemini_help_button.dart';
import 'package:jp_learning_app/widgets/messenger.dart';
import 'package:jp_learning_app/widgets/tts_button.dart';
import 'package:provider/provider.dart';
import 'package:jp_learning_app/utils/database.dart';

class LineDetailPage extends StatefulWidget {
  final Line line;

  const LineDetailPage({super.key, required this.line});

  @override
  State<LineDetailPage> createState() => _LineDetailPageState();
}

class _LineDetailPageState extends State<LineDetailPage> {
  bool _isGeneratingExplanation = false;
  Map<String, GrammarRule> _grammarRulesMap = {};
  bool _isLoadingGrammarRules = true;

  @override
  void initState() {
    super.initState();
    _loadGrammarRules();
  }

  Future<void> _refreshGrammarRules(Database db) async {
    final allRules = await db.getAllGrammarRules();
    _grammarRulesMap = {for (var rule in allRules) rule.name: rule};
  }

  Future<void> _loadGrammarRules() async {
    setState(() {
      _isLoadingGrammarRules = true;
    });
    try {
      final db = Provider.of<Database>(context, listen: false);
      await _refreshGrammarRules(db);
    } catch (e) {
      print('Error loading all grammar rules: $e');
    } finally {
      setState(() {
        _isLoadingGrammarRules = false;
      });
    }
  }

  Future<void> _callExternalGeminiExplanation(Database db, Line line) async {
    final settings = Provider.of<Settings>(context, listen: false);

    setState(() {
      _isGeneratingExplanation = true;
    });

    try {
      if (_grammarRulesMap.isEmpty && _isLoadingGrammarRules) {
        await _loadGrammarRules();
      }

      final List<String> ruleNames = _grammarRulesMap.keys.toList();

      final data = await generateGeminiExplanation(
          line.string, ruleNames, settings.geminiKey);
      if (data == null) {
        if (context.mounted) {
          setState(() {
            sendAlert(context, 'Explanation returned null.');
          });
        }
        return;
      }

      try {
        jsonDecode(jsonEncode(data));
      } catch (e) {
        throw Exception(
            'Generated explanation data is not valid JSON structure: $e');
      }

      int previousCount = _grammarRulesMap.length;
      await db.writeGeminiExplanationResult(data, line.id);
      await _refreshGrammarRules(db);
      int countDelta = _grammarRulesMap.length - previousCount;
      if (countDelta > 0) {
        sendAlert(context,
            "You have unlocked $countDelta new grammar rule${countDelta > 1 ? "s" : ""}!");
      }
    } catch (e) {
      if (context.mounted) {
        setState(() {
          sendAlert(context, 'Failed to generate explanation: $e');
        });
      }
      print('Line Explanation Error: $e');
    } finally {
      if (context.mounted) {
        setState(() {
          _isGeneratingExplanation = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final db = Provider.of<Database>(context);
    final settings = Provider.of<Settings>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Line Details'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: StreamBuilder<Line?>(
        stream: db.watchLineById(widget.line.id),
        builder: (context, lineSnapshot) {
          if (lineSnapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (lineSnapshot.hasError) {
            return Center(
                child: Text('Error loading line: ${lineSnapshot.error}'));
          } else if (!lineSnapshot.hasData || lineSnapshot.data == null) {
            return const Center(child: Text('Line not found.'));
          }

          final Line line = lineSnapshot.data!;
          List<Map<String, dynamic>> geminiExplanation = [];
          String? parsingError;

          if (line.geminiExplanation != null &&
              line.geminiExplanation!.isNotEmpty) {
            try {
              final decoded = jsonDecode(line.geminiExplanation!);
              if (decoded is List) {
                geminiExplanation = List<Map<String, dynamic>>.from(decoded);
              } else {
                parsingError = 'Explanation data is not a list.';
              }
            } catch (e) {
              parsingError = 'Failed to parse explanation: $e';
            }
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Japanese Line:',
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        line.string,
                        style: Theme.of(context).textTheme.headlineMedium,
                      ),
                    ),
                    TtsButton(text: line.string),
                  ],
                ),
                if (line.string != line.hiragana && settings.showHiragana)
                  Text(
                    line.hiragana,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                const Divider(height: 32),
                Text(
                  'Translation:',
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  line.translation,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const Divider(height: 32),
                Text(
                  'Associated Words:',
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                StreamBuilder<List<Word>>(
                  stream: db.watchWordsForLine(line.id),
                  builder: (context, wordsSnapshot) {
                    if (wordsSnapshot.connectionState ==
                        ConnectionState.waiting) {
                      return const CircularProgressIndicator();
                    } else if (wordsSnapshot.hasError) {
                      return Text(
                          'Error loading words: ${wordsSnapshot.error}');
                    } else if (!wordsSnapshot.hasData ||
                        wordsSnapshot.data!.isEmpty) {
                      return const Text('No words associated with this line.');
                    } else {
                      final words = wordsSnapshot.data!;
                      return Wrap(
                        spacing: 8.0,
                        runSpacing: 8.0,
                        children: words.map((word) {
                          return ActionChip(
                            label: Text(word.string),
                            avatar: const Icon(Icons.label_important),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      WordDetailPage(word: word),
                                ),
                              );
                            },
                          );
                        }).toList(),
                      );
                    }
                  },
                ),
                const Divider(height: 32),
                // --- Line Explanation Section ---
                Text(
                  'Full Explanation:',
                  style: Theme.of(context)
                      .textTheme
                      .headlineSmall
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                if (_isGeneratingExplanation || _isLoadingGrammarRules)
                  const Center(child: CircularProgressIndicator())
                else if (parsingError != null)
                  Text(
                    'Parsing Error: $parsingError',
                    style: const TextStyle(color: Colors.orange),
                  )
                else if (geminiExplanation.isNotEmpty)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: geminiExplanation.map<Widget>((item) {
                      final String text = item['text'] ?? 'N/A';
                      final String explanation =
                          item['explanation'] ?? 'No explanation provided.';
                      final List<dynamic> grammarRulesNames =
                          item['grammar_rules'] ?? [];

                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 4.0),
                        child: ExpansionTile(
                          expandedCrossAxisAlignment:
                              CrossAxisAlignment.stretch,
                          title: Text(text,
                              style:
                                  const TextStyle(fontWeight: FontWeight.bold)),
                          childrenPadding: const EdgeInsets.all(16.0),
                          children: [
                            Text(explanation),
                            if (grammarRulesNames.isNotEmpty) ...[
                              const SizedBox(height: 8.0),
                              const Text(
                                'Grammar Rules:',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              const SizedBox(height: 4.0),
                              Wrap(
                                spacing: 8.0,
                                runSpacing: 8.0,
                                children:
                                    grammarRulesNames.map<Widget>((ruleName) {
                                  final GrammarRule? rule =
                                      _grammarRulesMap[ruleName];
                                  if (rule != null) {
                                    return ActionChip(
                                      label: Text(rule.name),
                                      avatar: const Icon(Icons.rule),
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                GrammarRuleDetailPage(
                                                    grammarRule: rule),
                                          ),
                                        );
                                      },
                                    );
                                  } else {
                                    return const SizedBox.shrink();
                                  }
                                }).toList(),
                              ),
                            ],
                          ],
                        ),
                      );
                    }).toList(),
                  )
                else
                  Center(
                    child: ElevatedButton.icon(
                      onPressed: () => _callExternalGeminiExplanation(db, line),
                      icon: const Icon(Icons.edit),
                      label: const Text('Generate Explanation'),
                    ),
                  ),
                const SizedBox(height: 20),
              ],
            ),
          );
        },
      ),
      floatingActionButton: GeminiHelpButton(
          chatKey: widget.line.string, helpType: HelpType.line),
    );
  }
}
