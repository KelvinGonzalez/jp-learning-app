import 'dart:math';

import 'package:flutter/material.dart';
import 'package:jp_learning_app/pages/quiz.dart';
import 'package:jp_learning_app/utils/gemini.dart';
import 'package:jp_learning_app/utils/settings.dart';
import 'package:jp_learning_app/widgets/messenger.dart';
import 'package:provider/provider.dart';
import 'package:jp_learning_app/utils/database.dart';

class QuizzesPage extends StatefulWidget {
  final QuizQuestionType type;

  const QuizzesPage({super.key, required this.type});

  @override
  State<QuizzesPage> createState() => _QuizzesPageState();
}

class _QuizzesPageState extends State<QuizzesPage> {
  bool _waitingGeneration = false;

  Future<void> _generateNewQuiz(BuildContext context) async {
    const wordLimit = 5;
    final db = Provider.of<Database>(context, listen: false);
    final settings = Provider.of<Settings>(context, listen: false);
    List<String> references;
    switch (widget.type) {
      case QuizQuestionType.word:
        references =
            (await db.getRandomWords(wordLimit)).map((e) => e.string).toList();
        break;
      case QuizQuestionType.kanji:
        references =
            (await db.getRandomKanji(wordLimit)).map((e) => e.string).toList();
        break;
      case QuizQuestionType.grammar:
        references = (await db.getRandomGrammarRules(wordLimit))
            .map((e) => e.name)
            .toList();
        break;
    }
    if (references.isEmpty) {
      sendAlert(context, "Cannot generate quiz without references.");
      return;
    }
    final type = widget.type.name;
    final quizData = extractJsonResponse(await fetchGeminiResponse("""
        Using the ${type}s $references, generate a 10 question quiz.
        The quiz MUST be in English, but should help teach Japanese.
        The format for a quiz is {"questions": list[Question]},
        Question: {"question": str, "answers": list[str], "correct_answer": str, "reference": str}.
        "references" field value MUST be one of the ${type}s provided. It is a key so it MUST be the EXACT SAME.
        "answers" must be a list of 6 possible answers, none must be repeated.
        ${settings.showHiragana && widget.type != QuizQuestionType.kanji ? "For ALL Kanji in questions, show the Hiragana form" : ""}
        Use Hiragana instead if you're ever going to use Romaji.
        Do not repeat questions.
        The questions should be challenging.
        Return ONLY the JSON output, NOTHING ELSE EVER.
        """, settings.geminiKey, version: ApiVersion.twoDotFive));
    if (quizData == null) {
      sendAlert(context, "Could not generate quiz; try again.");
      return;
    }
    _goToQuiz(context, await db.writeQuiz(quizData, widget.type));
  }

  void _goToQuiz(BuildContext context, int quizId) {
    Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => QuizPage(quizId: quizId, type: widget.type)));
  }

  @override
  Widget build(BuildContext context) {
    final db = Provider.of<Database>(context);
    final typeName = widget.type.name;
    final typeNameCapitalized =
        widget.type.name[0].toUpperCase() + widget.type.name.substring(1);

    return Scaffold(
      appBar: AppBar(
        title: Text('$typeNameCapitalized Quizzes'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: StreamBuilder<List<QuizData>>(
        stream: db.watchAllQuizzes(widget.type),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(
                child:
                    Text('No $typeName quizzes found. Generate one to start!'));
          } else {
            final quizzes = snapshot.data!;
            return ListView.builder(
              padding:
                  const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
              itemCount: quizzes.length,
              itemBuilder: (context, index) {
                final quiz = quizzes[index];
                final words = quiz.questions.map((e) => e.reference).toSet();
                return Card(
                  margin: const EdgeInsets.symmetric(
                      vertical: 6.0, horizontal: 8.0),
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                        vertical: 8.0, horizontal: 16.0),
                    title: Text(
                        'Quiz on ${words.toList().sublist(0, min(2, words.length)).join(", ")}, and more'),
                    subtitle: Text(
                        '${!quiz.questions.any((e) => e.selectedAnswer == null) ? "FINISHED" : "ONGOING"} | Score: ${quiz.questions.where((e) => e.selectedAnswer == e.correctAnswer).length}/${quiz.questions.length}'),
                    trailing: const Icon(Icons.arrow_forward_ios),
                    onTap: () => _goToQuiz(context, quiz.id),
                  ),
                );
              },
            );
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          if (_waitingGeneration) return;
          setState(() {
            _waitingGeneration = true;
          });
          await _generateNewQuiz(context);
          setState(() {
            _waitingGeneration = false;
          });
        },
        child: _waitingGeneration
            ? const Padding(
                padding: EdgeInsets.all(16.0),
                child: CircularProgressIndicator(color: Colors.white),
              )
            : const Icon(Icons.add_box_rounded),
      ),
    );
  }
}
