import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:provider/provider.dart';

class TtsButton extends StatelessWidget {
  final String text;

  const TtsButton({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    final tts = Provider.of<FlutterTts>(context, listen: false);
    return PopScope(
      onPopInvokedWithResult: (didPop, result) => tts.stop(),
      child: IconButton(
          onPressed: () => tts.speak(text), icon: const Icon(Icons.volume_up)),
    );
  }
}
