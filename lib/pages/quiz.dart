import 'package:flutter/material.dart';
import 'package:jp_learning_app/pages/grammar_rule_detail.dart';
import 'package:jp_learning_app/pages/kanji_detail.dart';
import 'package:jp_learning_app/pages/word_detail.dart';
import 'package:provider/provider.dart';
import 'package:jp_learning_app/utils/database.dart';

class QuizPage extends StatefulWidget {
  final int quizId;
  final QuizQuestionType type;

  const QuizPage({
    super.key,
    required this.quizId,
    required this.type,
  });

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int _currentQuestionIndex = 0;

  void _nextQuestion(int questionsLength) {
    setState(() {
      if (_currentQuestionIndex < questionsLength) {
        _currentQuestionIndex++;
      }
    });
  }

  // void _retakeQuiz() {
  //   _loadQuestions();
  // }

  @override
  Widget build(BuildContext context) {
    final db = Provider.of<Database>(context, listen: false);
    return StreamBuilder(
        stream: db.watchDataForQuiz(widget.quizId, widget.type),
        builder: (context, snapshot) {
          final questions = snapshot.data?.questions ?? [];
          if (questions.isEmpty) {
            return Scaffold(
                appBar: AppBar(
                  title: const Text("Quiz In-Progress"),
                  backgroundColor: Theme.of(context).colorScheme.inversePrimary,
                ),
                body: const Center(child: CircularProgressIndicator()));
          }

          final currentQuestion = _currentQuestionIndex >= 0 &&
                  _currentQuestionIndex < questions.length
              ? questions[_currentQuestionIndex]
              : null;
          final isLastQuestion = _currentQuestionIndex == questions.length - 1;
          // final isQuizCompleted =
          //     !questions.any((e) => e.selectedAnswer == null);
          final isQuizCompleted = currentQuestion == null;
          final bool answerChecked = currentQuestion?.selectedAnswer != null;

          return Scaffold(
            appBar: AppBar(
              title: const Text("Quiz In-Progress"),
              backgroundColor: Theme.of(context).colorScheme.inversePrimary,
            ),
            body: isQuizCompleted
                ? _buildQuizResult(questions)
                : Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          'Question ${_currentQuestionIndex + 1} / ${questions.length}',
                          style: Theme.of(context).textTheme.titleMedium,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 20),
                        Expanded(
                            child: buildQuestionData(context, currentQuestion)),
                        const SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: answerChecked
                              ? () => _nextQuestion(questions.length)
                              : null,
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                            backgroundColor: Colors.blueAccent,
                            foregroundColor: Colors.white,
                          ),
                          child: Text(
                              isLastQuestion ? 'Finish Quiz' : 'Next Question'),
                        ),
                      ],
                    ),
                  ),
          );
        });
  }

  Stream<List<dynamic>> _getActionChipStream() {
    final db = Provider.of<Database>(context);
    switch (widget.type) {
      case QuizQuestionType.word:
        return db.watchWordsForQuiz(widget.quizId);
      case QuizQuestionType.kanji:
        return db.watchKanjiForQuiz(widget.quizId);
      case QuizQuestionType.grammar:
        return db.watchGrammarRulesForQuiz(widget.quizId);
    }
  }

  String _getReferenceText(dynamic reference) {
    switch (widget.type) {
      case QuizQuestionType.word:
      case QuizQuestionType.kanji:
        return reference.string;
      case QuizQuestionType.grammar:
        return reference.name;
    }
  }

  Widget _getReferencePage(dynamic reference) {
    switch (widget.type) {
      case QuizQuestionType.word:
        return WordDetailPage(word: reference);
      case QuizQuestionType.kanji:
        return KanjiPageDetail(kanjiText: reference.string);
      case QuizQuestionType.grammar:
        return GrammarRuleDetailPage(grammarRule: reference);
    }
  }

  Widget _buildQuizResult(final List<QuizQuestionData> questions) {
    final score =
        questions.where((e) => e.selectedAnswer == e.correctAnswer).length;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Quiz Completed!',
              style: Theme.of(context)
                  .textTheme
                  .headlineMedium
                  ?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Text(
              'Your Score: $score / ${questions.length}',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 20),
            StreamBuilder(
              stream: _getActionChipStream(),
              builder: (context, referenceSnapshot) {
                if (referenceSnapshot.connectionState ==
                    ConnectionState.waiting) {
                  return const CircularProgressIndicator();
                } else if (referenceSnapshot.hasError) {
                  return Text(
                      'Error loading references: ${referenceSnapshot.error}');
                } else if (!referenceSnapshot.hasData ||
                    referenceSnapshot.data!.isEmpty) {
                  return const Text('No references associated with this quiz.');
                } else {
                  final references = referenceSnapshot.data!;
                  return Wrap(
                    spacing: 8.0,
                    runSpacing: 8.0,
                    children: references.map((reference) {
                      return ActionChip(
                        label: Text(_getReferenceText(reference)),
                        avatar: Icon(widget.type.icon),
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) =>
                                  _getReferencePage(reference),
                            ),
                          );
                        },
                      );
                    }).toList(),
                  );
                }
              },
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: () => setState(() {
                _currentQuestionIndex = 0;
              }),
              style: ElevatedButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                backgroundColor: Colors.blue.shade700,
                foregroundColor: Colors.white,
              ),
              child: const Text('Review Quiz'),
            ),
            const SizedBox(height: 15),
            OutlinedButton(
              onPressed: () {
                Navigator.pop(context); // Go back to the list of quizzes
              },
              style: OutlinedButton.styleFrom(
                padding:
                    const EdgeInsets.symmetric(vertical: 15, horizontal: 30),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
                side: const BorderSide(color: Colors.blueAccent),
                foregroundColor: Colors.blueAccent,
              ),
              child: const Text('Back to Quizzes'),
            ),
          ],
        ),
      ),
    );
  }
}

Widget buildQuestionData(BuildContext context, QuizQuestionData data,
        {bool readOnly = false}) =>
    Column(children: [
      Card(
        elevation: 4,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Text(
            data.question,
            style: Theme.of(context).textTheme.headlineSmall,
            textAlign: TextAlign.center,
          ),
        ),
      ),
      const SizedBox(height: 20),
      Expanded(
        child: ListView.builder(
          itemCount: data.answers.length,
          itemBuilder: (context, index) {
            final answer = data.answers[index];
            final bool isCorrect = answer == data.correctAnswer;
            final bool isSelected = answer == data.selectedAnswer;
            final bool answerChecked = data.selectedAnswer != null;

            Color? tileColor;
            if (answerChecked) {
              if (isSelected) {
                tileColor =
                    isCorrect ? Colors.green.shade700 : Colors.red.shade700;
              } else if (isCorrect) {
                tileColor = Colors.green.shade900;
              }
            }

            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8.0),
              color: tileColor,
              child: ListTile(
                title: Text(
                  answer,
                  style: TextStyle(
                    fontSize: 18,
                    color: tileColor == null
                        ? Theme.of(context).textTheme.bodyLarge?.color
                        : Colors.white,
                  ),
                ),
                onTap: answerChecked || readOnly
                    ? null
                    : () => Provider.of<Database>(context, listen: false)
                        .updateQuestionSelectedAnswer(
                            data.id, answer, data.type),
              ),
            );
          },
        ),
      )
    ]);
