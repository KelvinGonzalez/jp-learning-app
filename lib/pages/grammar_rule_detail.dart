import 'package:flutter/material.dart';
import 'package:jp_learning_app/pages/single_question.dart';
import 'package:jp_learning_app/pages/word_detail.dart';
import 'package:jp_learning_app/utils/gemini_help_manager.dart';
import 'package:jp_learning_app/widgets/gemini_help_button.dart';
import 'package:provider/provider.dart';
import 'package:jp_learning_app/utils/database.dart';
import 'package:sliver_tools/sliver_tools.dart';

class GrammarRuleDetailPage extends StatelessWidget {
  final GrammarRule grammarRule;

  const GrammarRuleDetailPage({super.key, required this.grammarRule});

  @override
  Widget build(BuildContext context) {
    final db = Provider.of<Database>(context);

    const double maxChipWidth = 150.0;
    const double chipSpacing = 8.0;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Grammar Rule Details"),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: CustomScrollView(
          slivers: [
            // --- Initial Static Content (Rule Name & Description) ---
            SliverList(
              delegate: SliverChildListDelegate(
                [
                  Text(
                    grammarRule.name,
                    style: Theme.of(context).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    grammarRule.description,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ],
              ),
            ),

            // --- Necessary Words Section ---
            StreamBuilder<List<Word>>(
              stream: db.watchWordsForGrammarRule(grammarRule.id),
              builder: (context, wordsSnapshot) {
                if (wordsSnapshot.connectionState == ConnectionState.waiting) {
                  return const SliverToBoxAdapter(
                    child: Center(child: CircularProgressIndicator()),
                  );
                } else if (wordsSnapshot.hasError) {
                  return SliverToBoxAdapter(
                    child: Text(
                        'Error loading necessary words: ${wordsSnapshot.error}'),
                  );
                } else if (!wordsSnapshot.hasData ||
                    wordsSnapshot.data!.isEmpty) {
                  return const SliverToBoxAdapter(
                      child: SizedBox.shrink()); // Hide if empty
                } else {
                  final words = wordsSnapshot.data!;
                  return MultiSliver(
                    // MultiSliver groups title, grid, and divider
                    children: [
                      const SliverToBoxAdapter(
                          child: Divider(
                              height:
                                  32)), // Divider before this section's content
                      SliverToBoxAdapter(
                        child: Text(
                          'Necessary Words:',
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
                            final word = words[index];
                            return Align(
                              alignment: Alignment.centerLeft,
                              child: ActionChip(
                                label: Text(word.string),
                                avatar: const Icon(
                                    Icons.text_fields), // Icon for words
                                onPressed: () {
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

            // --- Questions about this grammar rule section ---
            StreamBuilder<List<QuizQuestionData>>(
              stream: db.watchQuestionsForGrammarRule(grammarRule.id),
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
                          'Questions About This Grammar Rule:',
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
          ],
        ),
      ),
      floatingActionButton:
          GeminiHelpButton(chatKey: grammarRule.name, helpType: HelpType.rule),
    );
  }
}
