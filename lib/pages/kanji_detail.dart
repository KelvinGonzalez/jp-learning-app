import 'package:flutter/material.dart';
import 'package:jp_learning_app/pages/single_question.dart';
import 'package:jp_learning_app/pages/word_detail.dart';
import 'package:jp_learning_app/utils/database.dart';
import 'package:jp_learning_app/utils/gemini_help_manager.dart';
import 'package:jp_learning_app/utils/settings.dart';
import 'package:jp_learning_app/widgets/gemini_help_button.dart';
import 'package:provider/provider.dart';
import 'package:sliver_tools/sliver_tools.dart';

class KanjiPageDetail extends StatefulWidget {
  final String kanjiText;

  const KanjiPageDetail({super.key, required this.kanjiText});

  @override
  State<KanjiPageDetail> createState() => _KanjiPageDetailState();
}

class _KanjiPageDetailState extends State<KanjiPageDetail> {
  MostFrequentWordResult? _kanjiWordMatch;
  bool _isLoadingDefinition = true;

  @override
  void initState() {
    super.initState();
    _loadKanjiDefinition();
  }

  @override
  void didUpdateWidget(KanjiPageDetail oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.kanjiText != widget.kanjiText) {
      _loadKanjiDefinition();
    }
  }

  Future<void> _loadKanjiDefinition() async {
    setState(() {
      _isLoadingDefinition = true;
      _kanjiWordMatch = null;
    });

    try {
      final db = Provider.of<Database>(context, listen: false);

      // Rule 1: Check for a word where its only character is the Kanji
      final Word? singleKanjiWord = await db.getWordByText(widget.kanjiText);
      if (singleKanjiWord != null) {
        if (mounted) {
          setState(() {
            _kanjiWordMatch = MostFrequentWordResult(
                text: singleKanjiWord.string,
                translation: singleKanjiWord.translation,
                usageCount: null);
          });
        }
        return;
      }

      // Rule 2: Find the most frequent word containing the Kanji
      final MostFrequentWordResult? mostFrequentWord =
          await db.getMostFrequentWordContainingKanji(widget.kanjiText);

      if (mounted) {
        setState(() {
          _kanjiWordMatch = mostFrequentWord;
        });
      }
    } catch (e) {
      debugPrint('Error loading Kanji definition: $e');
      if (mounted) {
        setState(() {
          _kanjiWordMatch = null;
        });
      }
    } finally {
      if (mounted) {
        setState(() {
          _isLoadingDefinition = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final db = Provider.of<Database>(context, listen: false);
    final settings = Provider.of<Settings>(context);

    const double maxChipWidth = 150.0;
    const double chipSpacing = 8.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Kanji Details"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: StreamBuilder<KanjiData?>(
        stream: db.watchKanjiByText(widget.kanjiText),
        builder: (context, kanjiSnapshot) {
          if (kanjiSnapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (kanjiSnapshot.hasError) {
            return Center(
                child: Text('Error loading Kanji: ${kanjiSnapshot.error}'));
          }
          if (!kanjiSnapshot.hasData || kanjiSnapshot.data == null) {
            return const Center(child: Text('Kanji not found.'));
          }

          final KanjiData kanji = kanjiSnapshot.data!;

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: CustomScrollView(
              slivers: [
                // --- Initial Static Content ---
                SliverList(
                  delegate: SliverChildListDelegate(
                    [
                      Center(
                        child: Text(
                          kanji.string,
                          style: Theme.of(context)
                              .textTheme
                              .displayLarge
                              ?.copyWith(
                                  fontWeight: FontWeight.bold, fontSize: 160),
                        ),
                      ),
                      const Divider(height: 32),
                      Text(
                        'Definition of ${_kanjiWordMatch?.text ?? widget.kanjiText}:',
                        style: Theme.of(context)
                            .textTheme
                            .headlineSmall
                            ?.copyWith(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      _isLoadingDefinition
                          ? const Align(
                              alignment: Alignment.centerLeft,
                              child: CircularProgressIndicator(),
                            )
                          : Text(
                              _kanjiWordMatch?.translation ??
                                  'No definition found.',
                              style: Theme.of(context).textTheme.titleLarge,
                            ),
                    ],
                  ),
                ),

                // --- Questions about this kanji section ---
                StreamBuilder<List<QuizQuestionData>>(
                  stream: db.watchQuestionsForKanji(kanji.string),
                  builder: (context, questionsDataSnapshot) {
                    if (questionsDataSnapshot.connectionState ==
                        ConnectionState.waiting) {
                      return const SliverToBoxAdapter(
                        child: Center(child: CircularProgressIndicator()),
                      );
                    } else if (questionsDataSnapshot.hasError) {
                      return SliverToBoxAdapter(
                        child: Text(
                            'Error loading quiz questions: ${questionsDataSnapshot.error}'),
                      );
                    } else if (!questionsDataSnapshot.hasData ||
                        questionsDataSnapshot.data!.isEmpty) {
                      return const SliverToBoxAdapter(child: SizedBox.shrink());
                    } else {
                      final questionsData = questionsDataSnapshot.data!;
                      return MultiSliver(
                        children: [
                          const SliverToBoxAdapter(child: Divider(height: 32)),
                          SliverToBoxAdapter(
                            child: Text(
                              'Questions About This Kanji:',
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineSmall
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                          ),
                          const SliverToBoxAdapter(child: SizedBox(height: 8)),
                          SliverGrid(
                            gridDelegate:
                                const SliverGridDelegateWithMaxCrossAxisExtent(
                              maxCrossAxisExtent: maxChipWidth,
                              mainAxisSpacing: chipSpacing,
                              crossAxisSpacing: chipSpacing,
                              childAspectRatio: maxChipWidth / 48.0,
                            ),
                            delegate: SliverChildBuilderDelegate(
                              (context, index) {
                                final question = questionsData[index];
                                return Align(
                                  alignment: Alignment.centerLeft,
                                  child: ActionChip(
                                    label: Text(question.question),
                                    avatar: const Icon(Icons.quiz),
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              SingleQuestionPage(
                                                  question: question),
                                        ),
                                      );
                                    },
                                  ),
                                );
                              },
                              childCount: questionsData.length,
                            ),
                          ),
                        ],
                      );
                    }
                  },
                ),

                // --- Words Containing This Kanji Section ---
                StreamBuilder<List<Word>>(
                  stream: db.watchWordsContainingKanji(kanji.string),
                  builder: (context, wordsSnapshot) {
                    if (wordsSnapshot.connectionState ==
                        ConnectionState.waiting) {
                      return const SliverToBoxAdapter(
                        child: Center(child: CircularProgressIndicator()),
                      );
                    } else if (wordsSnapshot.hasError) {
                      return SliverToBoxAdapter(
                        child:
                            Text('Error loading words: ${wordsSnapshot.error}'),
                      );
                    } else if (!wordsSnapshot.hasData ||
                        wordsSnapshot.data!.isEmpty) {
                      return const SliverToBoxAdapter(child: SizedBox.shrink());
                    } else {
                      final words = wordsSnapshot.data!;
                      return MultiSliver(
                        children: [
                          const SliverToBoxAdapter(child: Divider(height: 32)),
                          SliverToBoxAdapter(
                            child: Text(
                              'Words Containing This Kanji:',
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineSmall
                                  ?.copyWith(fontWeight: FontWeight.bold),
                            ),
                          ),
                          const SliverToBoxAdapter(child: SizedBox(height: 8)),
                          SliverList(
                            delegate: SliverChildBuilderDelegate(
                              (context, index) {
                                final word = words[index];
                                return Card(
                                  margin:
                                      const EdgeInsets.symmetric(vertical: 4),
                                  child: ListTile(
                                    title: Text(word.string),
                                    subtitle: settings.showHiragana
                                        ? Text(word.hiragana)
                                        : null,
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              WordDetailPage(word: word),
                                        ),
                                      );
                                    },
                                  ),
                                );
                              },
                              childCount: words.length,
                            ),
                          ),
                        ],
                      );
                    }
                  },
                ),
              ],
            ),
          );
        },
      ),
      floatingActionButton:
          GeminiHelpButton(chatKey: widget.kanjiText, helpType: HelpType.kanji),
    );
  }
}
