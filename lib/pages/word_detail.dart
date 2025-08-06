import 'package:flutter/material.dart';
import 'package:jp_learning_app/pages/grammar_rule_detail.dart';
import 'package:jp_learning_app/pages/kanji_detail.dart';
import 'package:jp_learning_app/pages/line_detail.dart';
import 'package:jp_learning_app/pages/single_question.dart';
import 'package:jp_learning_app/utils/database.dart';
import 'package:jp_learning_app/utils/gemini_help_manager.dart';
import 'package:jp_learning_app/utils/kana_to_romaji.dart';
import 'package:jp_learning_app/utils/settings.dart';
import 'package:jp_learning_app/widgets/gemini_help_button.dart';
import 'package:jp_learning_app/widgets/tts_button.dart';
import 'package:provider/provider.dart';
import 'package:sliver_tools/sliver_tools.dart';

class WordDetailPage extends StatelessWidget {
  final Word word;

  const WordDetailPage({super.key, required this.word});

  @override
  Widget build(BuildContext context) {
    final db = Provider.of<Database>(context);
    final settings = Provider.of<Settings>(context);

    const double maxChipWidth = 150.0;
    const double chipSpacing = 8.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Word Details"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: CustomScrollView(
          slivers: [
            // --- Initial Static Content ---
            SliverList(
              delegate: SliverChildListDelegate(
                [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          word.string,
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                      ),
                      TtsButton(text: word.string),
                    ],
                  ),
                  if (word.string != word.hiragana && settings.showHiragana)
                    Text(
                      "${word.hiragana}${settings.showRomaji ? "  [ ${KanaConverter.convertHiraganaToRomaji(word.hiragana)} ]" : ""}",
                      style: Theme.of(context).textTheme.titleLarge,
                    )
                  else if (settings.showRomaji && settings.showHiragana)
                    Text(
                      KanaConverter.convertHiraganaToRomaji(word.hiragana),
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  const SizedBox(height: 8),
                  Text(
                    'Type: ${word.type}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const Divider(height: 32),
                  Text(
                    'Definition:',
                    style: Theme.of(context)
                        .textTheme
                        .headlineSmall
                        ?.copyWith(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    word.translation,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ],
              ),
            ),

            // --- Associated Kanji Section ---
            StreamBuilder<List<KanjiData>>(
              stream: db.watchKanjiForWord(word.string),
              builder: (context, kanjiSnapshot) {
                if (kanjiSnapshot.connectionState == ConnectionState.waiting) {
                  return const SliverToBoxAdapter(
                    child: Center(child: CircularProgressIndicator()),
                  );
                } else if (kanjiSnapshot.hasError) {
                  return SliverToBoxAdapter(
                    child: Text('Error loading Kanji: ${kanjiSnapshot.error}'),
                  );
                } else if (!kanjiSnapshot.hasData ||
                    kanjiSnapshot.data!.isEmpty) {
                  return const SliverToBoxAdapter(child: SizedBox.shrink());
                } else {
                  final kanji = kanjiSnapshot.data!;
                  return MultiSliver(
                    children: [
                      const SliverToBoxAdapter(child: Divider(height: 32)),
                      SliverToBoxAdapter(
                        child: Text(
                          'Associated Kanji:',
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
                            final k = kanji[index];
                            return Align(
                              alignment: Alignment.centerLeft,
                              child: ActionChip(
                                label: Text(k.string),
                                avatar: const Icon(Icons.brush),
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          KanjiPageDetail(kanjiText: k.string),
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                          childCount: kanji.length,
                        ),
                      ),
                    ],
                  );
                }
              },
            ),

            // --- Words This Word Contains (Children) Section ---
            StreamBuilder<List<Word>>(
              stream: db.watchChildWordsForParent(word.string),
              builder: (context, childrenSnapshot) {
                if (childrenSnapshot.connectionState ==
                    ConnectionState.waiting) {
                  return const SliverToBoxAdapter(
                    child: Center(child: CircularProgressIndicator()),
                  );
                } else if (childrenSnapshot.hasError) {
                  return SliverToBoxAdapter(
                    child: Text(
                        'Error loading contained words: ${childrenSnapshot.error}'),
                  );
                } else if (!childrenSnapshot.hasData ||
                    childrenSnapshot.data!.isEmpty) {
                  return const SliverToBoxAdapter(child: SizedBox.shrink());
                } else {
                  final children = childrenSnapshot.data!;
                  return MultiSliver(
                    children: [
                      const SliverToBoxAdapter(child: Divider(height: 32)),
                      SliverToBoxAdapter(
                        child: Text(
                          'Words This Word Contains:',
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
                            final childWord = children[index];
                            return Align(
                              alignment: Alignment.centerLeft,
                              child: ActionChip(
                                label: Text(childWord.string),
                                avatar:
                                    const Icon(Icons.subdirectory_arrow_right),
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          WordDetailPage(word: childWord),
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                          childCount: children.length,
                        ),
                      ),
                    ],
                  );
                }
              },
            ),

            // --- Words This Word Is Part Of (Parents) Section ---
            StreamBuilder<List<Word>>(
              stream: db.watchParentWordsForChild(word.string),
              builder: (context, parentsSnapshot) {
                if (parentsSnapshot.connectionState ==
                    ConnectionState.waiting) {
                  return const SliverToBoxAdapter(
                    child: Center(child: CircularProgressIndicator()),
                  );
                } else if (parentsSnapshot.hasError) {
                  return SliverToBoxAdapter(
                    child: Text(
                        'Error loading parent words: ${parentsSnapshot.error}'),
                  );
                } else if (!parentsSnapshot.hasData ||
                    parentsSnapshot.data!.isEmpty) {
                  return const SliverToBoxAdapter(child: SizedBox.shrink());
                } else {
                  final parents = parentsSnapshot.data!;
                  return MultiSliver(
                    children: [
                      const SliverToBoxAdapter(child: Divider(height: 32)),
                      SliverToBoxAdapter(
                        child: Text(
                          'Words This Word Is Part Of:',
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
                            final parentWord = parents[index];
                            return Align(
                              alignment: Alignment.centerLeft,
                              child: ActionChip(
                                label: Text(parentWord.string),
                                avatar: const Icon(Icons.call_made),
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          WordDetailPage(word: parentWord),
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                          childCount: parents.length,
                        ),
                      ),
                    ],
                  );
                }
              },
            ),

            // --- Grammar Rules This Word Is Necessary For Section ---
            StreamBuilder<List<GrammarRule>>(
              stream: db.watchGrammarRulesForWord(word.string),
              builder: (context, grammarRulesSnapshot) {
                if (grammarRulesSnapshot.connectionState ==
                    ConnectionState.waiting) {
                  return const SliverToBoxAdapter(
                    child: Center(child: CircularProgressIndicator()),
                  );
                } else if (grammarRulesSnapshot.hasError) {
                  return SliverToBoxAdapter(
                    child: Text(
                        'Error loading necessary grammar rules: ${grammarRulesSnapshot.error}'),
                  );
                } else if (!grammarRulesSnapshot.hasData ||
                    grammarRulesSnapshot.data!.isEmpty) {
                  return const SliverToBoxAdapter(child: SizedBox.shrink());
                } else {
                  final grammarRules = grammarRulesSnapshot.data!;
                  return MultiSliver(
                    children: [
                      const SliverToBoxAdapter(child: Divider(height: 32)),
                      SliverToBoxAdapter(
                        child: Text(
                          'Grammar Rules This Word Is Necessary For:',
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
                            final rule = grammarRules[index];
                            return Align(
                              alignment: Alignment.centerLeft,
                              child: ActionChip(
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
                              ),
                            );
                          },
                          childCount: grammarRules.length,
                        ),
                      ),
                    ],
                  );
                }
              },
            ),

            // --- Grammar Rules Modifying This Word Section ---
            StreamBuilder<List<GrammarRule>>(
              stream: db.watchGrammarModificationsForWord(word.string),
              builder: (context, grammarModificationsSnapshot) {
                if (grammarModificationsSnapshot.connectionState ==
                    ConnectionState.waiting) {
                  return const SliverToBoxAdapter(
                    child: Center(child: CircularProgressIndicator()),
                  );
                } else if (grammarModificationsSnapshot.hasError) {
                  return SliverToBoxAdapter(
                    child: Text(
                        'Error loading modifying grammar rules: ${grammarModificationsSnapshot.error}'),
                  );
                } else if (!grammarModificationsSnapshot.hasData ||
                    grammarModificationsSnapshot.data!.isEmpty) {
                  return const SliverToBoxAdapter(child: SizedBox.shrink());
                } else {
                  final grammarModifications =
                      grammarModificationsSnapshot.data!;
                  return MultiSliver(
                    children: [
                      const SliverToBoxAdapter(child: Divider(height: 32)),
                      SliverToBoxAdapter(
                        child: Text(
                          'Grammar Rules Modifying This Word:',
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
                            final rule = grammarModifications[index];
                            return Align(
                              alignment: Alignment.centerLeft,
                              child: ActionChip(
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
                              ),
                            );
                          },
                          childCount: grammarModifications.length,
                        ),
                      ),
                    ],
                  );
                }
              },
            ),

            // --- Questions about this word section ---
            StreamBuilder<List<QuizQuestionData>>(
              stream: db.watchQuestionsForWord(word.string),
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
                          'Questions About This Word:',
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
                                      builder: (context) => SingleQuestionPage(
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

            // --- Lines Containing This Word Section ---
            StreamBuilder<List<Line>>(
              stream: db.watchLinesContainingWord(word.string),
              builder: (context, linesSnapshot) {
                if (linesSnapshot.connectionState == ConnectionState.waiting) {
                  return const SliverToBoxAdapter(
                    child: Center(child: CircularProgressIndicator()),
                  );
                } else if (linesSnapshot.hasError) {
                  return SliverToBoxAdapter(
                    child: Text('Error loading lines: ${linesSnapshot.error}'),
                  );
                } else if (!linesSnapshot.hasData ||
                    linesSnapshot.data!.isEmpty) {
                  return const SliverToBoxAdapter(child: SizedBox.shrink());
                } else {
                  final lines = linesSnapshot.data!;
                  return MultiSliver(
                    children: [
                      const SliverToBoxAdapter(child: Divider(height: 32)),
                      SliverToBoxAdapter(
                        child: Text(
                          'Lines Containing This Word:',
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
                            final line = lines[index];
                            return Card(
                              margin: const EdgeInsets.symmetric(vertical: 4),
                              child: ListTile(
                                title: Text(line.string),
                                subtitle: settings.showTranslations
                                    ? Text(line.translation)
                                    : null,
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          LineDetailPage(line: line),
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                          childCount: lines.length,
                        ),
                      ),
                    ],
                  );
                }
              },
            ),
          ],
        ),
      ),
      floatingActionButton:
          GeminiHelpButton(chatKey: word.string, helpType: HelpType.word),
    );
  }
}
