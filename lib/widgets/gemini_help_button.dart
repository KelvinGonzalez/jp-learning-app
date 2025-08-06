import 'package:flutter/material.dart';
import 'package:jp_learning_app/utils/gemini_help_manager.dart';
import 'package:jp_learning_app/utils/settings.dart';
import 'package:jp_learning_app/utils/subtitle_processing_manager.dart';
import 'package:jp_learning_app/widgets/messenger.dart';
import 'package:provider/provider.dart';
import 'package:jp_learning_app/pages/gemini_chat.dart';

class GeminiHelpButton extends StatelessWidget {
  final String chatKey;
  final HelpType helpType;

  const GeminiHelpButton({
    super.key,
    required this.chatKey,
    required this.helpType,
  });

  @override
  Widget build(BuildContext context) {
    final geminiHelpManager = Provider.of<GeminiHelpManager>(context);
    final subtitleManager = Provider.of<SubtitleProcessingManager>(context);
    final settings = Provider.of<Settings>(context);

    return FloatingActionButton(
      onPressed: subtitleManager.isProcessing
          ? () =>
              sendAlert(context, "Cannot ask for help while translating lines.")
          : () {
              if (geminiHelpManager.getConversation(chatKey).isEmpty) {
                geminiHelpManager.startGeminiHelp(
                    chatKey, helpType, settings.geminiKey);
              }
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => GeminiChatPage(
                    chatKey: chatKey,
                    helpType: helpType,
                  ),
                ),
              );
            },
      child: const Icon(Icons.help),
    );
  }
}
