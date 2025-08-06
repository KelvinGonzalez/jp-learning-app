import 'package:flutter/material.dart';
import 'package:jp_learning_app/pages/quiz.dart';
import 'package:jp_learning_app/utils/database.dart';

class SingleQuestionPage extends StatelessWidget {
  final QuizQuestionData question;

  const SingleQuestionPage({super.key, required this.question});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Quiz Question Details"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: buildQuestionData(context, question, readOnly: true),
      ),
    );
  }
}
