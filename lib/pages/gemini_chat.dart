import 'package:flutter/material.dart';
import 'package:jp_learning_app/utils/gemini_help_manager.dart';
import 'package:jp_learning_app/utils/settings.dart';
import 'package:provider/provider.dart';

class GeminiChatPage extends StatefulWidget {
  final String chatKey;
  final HelpType helpType;

  const GeminiChatPage(
      {super.key, required this.chatKey, required this.helpType});

  @override
  State<GeminiChatPage> createState() => _GeminiChatPageState();
}

class _GeminiChatPageState extends State<GeminiChatPage> {
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final geminiHelpManager = Provider.of<GeminiHelpManager>(context);
    final List<ChatMessage> chatHistory =
        geminiHelpManager.getConversation(widget.chatKey);
    final bool isLoading = geminiHelpManager.isLoading(widget.chatKey);
    final String? error = geminiHelpManager.getError(widget.chatKey);
    final settings = Provider.of<Settings>(context);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToBottom();
    });

    return Scaffold(
      appBar: AppBar(
        title: Text('Help: ${widget.chatKey}'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(8.0),
              itemCount: chatHistory.length,
              itemBuilder: (context, index) {
                final message = chatHistory[index];
                return Align(
                  alignment: message.isUser
                      ? Alignment.centerRight
                      : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 4.0),
                    padding: const EdgeInsets.all(12.0),
                    decoration: BoxDecoration(
                      color: message.isUser
                          ? Colors.blue.shade700
                          : Colors.grey.shade700,
                      borderRadius: BorderRadius.circular(16.0),
                    ),
                    child: Text(
                      message.text,
                      style: const TextStyle(color: Colors.white),
                    ),
                  ),
                );
              },
            ),
          ),
          if (isLoading)
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: LinearProgressIndicator(),
            ),
          if (error != null)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Text(
                'Error: $error',
                style: const TextStyle(color: Colors.red),
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    decoration: InputDecoration(
                      hintText: 'Type a message...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16.0, vertical: 10.0),
                    ),
                    onSubmitted: (text) {
                      if (!isLoading) {
                        geminiHelpManager.continueGeminiHelp(
                            widget.chatKey, text, settings.geminiKey);
                        _messageController.clear();
                      }
                    },
                  ),
                ),
                const SizedBox(width: 8.0),
                FloatingActionButton(
                  onPressed: isLoading
                      ? null
                      : () {
                          geminiHelpManager.continueGeminiHelp(widget.chatKey,
                              _messageController.text, settings.geminiKey);
                          _messageController.clear();
                        },
                  mini: true,
                  child: isLoading
                      ? const Padding(
                          padding: EdgeInsets.all(12.0),
                          child: CircularProgressIndicator(
                            valueColor:
                                AlwaysStoppedAnimation<Color>(Colors.white),
                          ),
                        )
                      : const Icon(Icons.send),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
