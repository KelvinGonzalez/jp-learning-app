import 'package:jp_learning_app/utils/gemini.dart';
import 'package:flutter/material.dart';

enum HelpType {
  word("word"),
  line("line"),
  kanji("kanji"),
  rule("grammar rule");

  final String text;

  const HelpType(this.text);
}

class ChatMessage {
  final String text;
  final bool isUser;

  ChatMessage({required this.text, required this.isUser});
}

class GeminiHelpManager extends ChangeNotifier {
  final Map<String, List<ChatMessage>> _conversationsMap = {};
  final Map<String, bool> _isLoadingMap = {};
  final Map<String, String?> _errorMap = {};

  List<ChatMessage> getConversation(String key) {
    return _conversationsMap[key] ?? [];
  }

  bool isLoading(String key) {
    return _isLoadingMap[key] ?? false;
  }

  String? getError(String key) {
    return _errorMap[key];
  }

  Future<void> startGeminiHelp(String key, HelpType type, String apiKey) async {
    if (_conversationsMap.containsKey(key)) {
      _isLoadingMap[key] = false;
      _errorMap[key] = null;
      notifyListeners();
      return;
    }

    _conversationsMap[key] = [];
    _isLoadingMap[key] = true;
    _errorMap[key] = null;
    notifyListeners();

    final initialPrompt =
        "I need help understanding the ${type.text} '$key'. Please explain it to me.";

    _conversationsMap[key]!.add(ChatMessage(text: initialPrompt, isUser: true));
    notifyListeners();

    try {
      final response = await fetchGeminiResponse(
          "You are helping learn Japanese. Do not use ANY formatting aside from raw text, the app cannot understand markdown. Prompt: $initialPrompt.",
          apiKey,
          version: ApiVersion.twoDotFiveLite);
      _conversationsMap[key]!.add(ChatMessage(text: response, isUser: false));
    } catch (e) {
      _errorMap[key] = 'Failed to get initial response: $e';
      _conversationsMap[key]!
          .add(ChatMessage(text: 'Error: ${e.toString()}', isUser: false));
    } finally {
      _isLoadingMap[key] = false;
      notifyListeners();
    }
  }

  Future<void> continueGeminiHelp(
      String key, String message, String apiKey) async {
    if (!_conversationsMap.containsKey(key)) {
      print('Attempted to continue non-existent chat for key: $key');
      return;
    }
    if (message.trim().isEmpty) return;

    _conversationsMap[key]!.add(ChatMessage(text: message, isUser: true));
    _isLoadingMap[key] = true;
    _errorMap[key] = null;
    notifyListeners();

    try {
      final response = await fetchGeminiResponse(
          "You are helping learn Japanese. Use the chat history as context: ${_conversationsMap[key]!.map((e) => e.text)}. Respond to the following message: $message. Return only your response to the message. Do NOT use markdown, only raw text.",
          apiKey,
          version: ApiVersion.twoDotFiveLite);
      _conversationsMap[key]!.add(ChatMessage(text: response, isUser: false));
    } catch (e) {
      _errorMap[key] = 'Failed to get response: $e';
      _conversationsMap[key]!
          .add(ChatMessage(text: 'Error: ${e.toString()}', isUser: false));
    } finally {
      _isLoadingMap[key] = false;
      notifyListeners();
    }
  }
}
