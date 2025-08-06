import 'package:flutter/material.dart';

class ConfirmationDialogue extends StatelessWidget {
  final String question;
  final String? description;

  const ConfirmationDialogue(
      {super.key, required this.question, this.description});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(question),
      content: description != null ? Text(description!) : null,
      actions: [
        TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("No")),
        TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text("Yes")),
      ],
    );
  }
}

Future<bool> askConfirmation(BuildContext context, String question,
    [String? description]) async {
  return await showDialog<bool>(
          context: context,
          builder: (context) => ConfirmationDialogue(
                question: question,
                description: description,
              )) ??
      false;
}
