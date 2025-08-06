import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:jp_learning_app/utils/gemini.dart';
import 'package:jp_learning_app/utils/settings.dart';
import 'package:provider/provider.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:speech_to_text/speech_recognition_result.dart';

enum ConversationState { idle, listening, thinking, speaking }

class CallPage extends StatefulWidget {
  const CallPage({super.key});

  @override
  State<CallPage> createState() => _CallPageState();
}

class _CallPageState extends State<CallPage> {
  final SpeechToText _speechToText = SpeechToText();
  final FlutterTts _flutterTts = FlutterTts();
  final List<(String, String, String)> _messages = [];
  final StringBuffer _accumulatedText = StringBuffer();

  bool _acceptedCall = false;
  ConversationState _currentState = ConversationState.idle;
  String _userText = "";
  String _aiText = "";
  bool _isMicButtonPressed = false;

  @override
  void initState() {
    super.initState();
    _initServices();
  }

  Future<void> _initServices() async {
    await _speechToText.initialize();
    await _setupTts();
  }

  Future<void> _setupTts() async {
    await _flutterTts.setLanguage("ja-JP");
    await _flutterTts.setSpeechRate(0.5);
    _flutterTts.setStartHandler(() => _setUiState(ConversationState.speaking));
    _flutterTts.setCompletionHandler(() => _setUiState(ConversationState.idle));
    _flutterTts.setErrorHandler((msg) {
      print("TTS Error: $msg");
      _setUiState(ConversationState.idle);
    });
  }

  @override
  void dispose() {
    _flutterTts.stop();
    _speechToText.stop();
    _speechToText.cancel();
    super.dispose();
  }

  void _setUiState(ConversationState newState) {
    if (!mounted) return;
    setState(() => _currentState = newState);
  }

  void _startListening({bool isRestart = false}) async {
    if (!isRestart) {
      if (!_speechToText.isAvailable ||
          _currentState != ConversationState.idle) {
        return;
      }
      setState(() {
        _userText = "";
        _aiText = "";
        _accumulatedText.clear();
      });
    }
    _setUiState(ConversationState.listening);
    _speechToText.listen(
      onResult: _onSpeechResult,
      localeId: 'ja-JP',
      onDevice: false,
      listenMode: ListenMode.dictation,
    );
  }

  void _onSpeechResult(SpeechRecognitionResult result) {
    if (!mounted) return;
    setState(() {
      _userText = result.recognizedWords;
    });

    if (result.finalResult) {
      if (_userText.isNotEmpty) {
        _accumulatedText.write("$_userText ");
      }
      if (_isMicButtonPressed) {
        _startListening(isRestart: true);
      }
    }
  }

  void _handleMicRelease() {
    if (_currentState != ConversationState.listening) return;
    _speechToText.stop();

    Future.delayed(const Duration(milliseconds: 500)).then((_) {
      _sendToGemini();
    });
  }

  Future<void> _sendToGemini() async {
    _setUiState(ConversationState.thinking);

    final finalUserText = _accumulatedText.toString().trim();
    final settings = Provider.of<Settings>(context, listen: false);

    if (finalUserText.isEmpty) {
      _setUiState(ConversationState.idle);
      return;
    }

    try {
      final response = extractJsonResponse(await fetchGeminiResponse("""
      For the duration of this chat, you are NOT an LLM, instead you are a friend.
      You are on a call with a person learning Japanese.
      Always answer them in Japanese regardless of what language they use.
      This is what the said to you: "$finalUserText".
      Keep your answers brief, but engaging, like in a conversation. Ask questions to keep the user talking.
      Do not use special characters that may disrupt the Text-To-Speech.
      This is the full log of the conversation so far: ${_messages.map((e) => (
                e.$1,
                e.$2
              ))}.
      The conversation log is a list of Tuples that shows whose and what the message is.
      USE the message log as CONTEXT, but FOCUS on the CURRENT message mainly.
      Your output format is: {"user": Message, "gemini": Message}, where Message: {"message": str, "translation": str}.
      An example output would be: {"user": {"message": "おはよう", "translation": "Good morning."}, "gemini": {"message": "おはようございます", "translation": "Good morning."}}
      This means you must translate both your message and the user's message.
      You must ONLY output this JSON EXACTLY AS SHOWN. No other outputs under ANY circumstances EVER.
      """, settings.geminiKey, version: ApiVersion.twoDotFiveLite));

      if (response == null) {
        _setUiState(ConversationState.idle);
        throw Exception("Message returned null");
      }

      setState(() {
        _aiText = response["gemini"]["message"];
        _messages.add(("User", finalUserText, response["user"]["translation"]));
        _messages.add(("Gemini", _aiText, response["gemini"]["translation"]));
      });
      await _flutterTts.speak(_aiText);
    } catch (e) {
      print("Error sending message to Gemini: $e");
      _setUiState(ConversationState.idle);
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: Colors.black,
        body: _acceptedCall
            ? Stack(
                alignment: Alignment.center,
                children: [
                  _buildAiAvatar(),
                  _buildEphemeralSubtitles(),
                  _buildBottomControlBar(),
                ],
              )
            : _requestCallScreen(),
      ),
    );
  }

  Widget _requestCallScreen() {
    return SafeArea(
      child: Stack(
        fit: StackFit.expand,
        children: [
          Container(
              decoration: const BoxDecoration(
                  gradient: RadialGradient(
            center: Alignment.center,
            radius: 1.5,
            colors: [
              Colors.purpleAccent,
              Colors.purple,
              Colors.deepPurple,
              Colors.indigo,
            ],
          ))),
          Container(
            color: Colors.black.withOpacity(0.5),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(flex: 2),
              Text(
                'Chat Bot',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  shadows: [
                    Shadow(
                        blurRadius: 10.0, color: Colors.black.withOpacity(0.5)),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'is calling...',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white.withOpacity(0.8),
                  shadows: [
                    Shadow(
                        blurRadius: 8.0, color: Colors.black.withOpacity(0.5)),
                  ],
                ),
              ),
              const Spacer(flex: 4),
              _buildActionButtons(context),
              const Spacer(flex: 1),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildCallButton(
          context: context,
          icon: Icons.call_end,
          label: 'Decline',
          color: Colors.redAccent,
          onPressed: () {
            Navigator.of(context).pop();
          },
        ),
        _buildCallButton(
          context: context,
          icon: Icons.call,
          label: 'Accept',
          color: Colors.green,
          onPressed: () {
            setState(() {
              _acceptedCall = true;
            });
          },
        ),
      ],
    );
  }

  Widget _buildCallButton({
    required BuildContext context,
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return Column(
      children: [
        GestureDetector(
          onTap: onPressed,
          child: Container(
            width: 70,
            height: 70,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  spreadRadius: 2,
                  blurRadius: 10,
                ),
              ],
            ),
            child: Icon(icon, color: Colors.white, size: 35),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          label,
          style: const TextStyle(color: Colors.white, fontSize: 16),
        ),
      ],
    );
  }

  Widget _buildAiAvatar() {
    return Center(
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        width: 180,
        height: 180,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: _getStateColor().withOpacity(0.1),
          border: Border.all(color: _getStateColor(), width: 4.0),
        ),
        child: Center(
          child: Icon(_getIconForState(), color: Colors.white, size: 60),
        ),
      ),
    );
  }

  Widget _buildEphemeralSubtitles() {
    String displayText = "";
    if (_currentState == ConversationState.listening ||
        _currentState == ConversationState.thinking ||
        _currentState == ConversationState.speaking) {
      displayText = _accumulatedText.toString();
    }
    if (_currentState == ConversationState.speaking) {
      displayText = _aiText;
    }

    return Positioned(
      bottom: MediaQuery.of(context).size.height * 0.25,
      left: 20,
      right: 20,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 400),
        opacity: displayText.isNotEmpty ? 1.0 : 0.0,
        child: Text(
          displayText,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white.withOpacity(
                _currentState == ConversationState.speaking ? 1.0 : 0.8),
            fontSize: 20,
            fontWeight: _currentState == ConversationState.speaking
                ? FontWeight.bold
                : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildBottomControlBar() {
    return Positioned(
      bottom: 40,
      left: 0,
      right: 0,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildHistoryButton(),
              const SizedBox(width: 192),
              _buildEndCallButton(),
            ],
          ),
          _buildMicButton(),
        ],
      ),
    );
  }

  Widget _buildHistoryButton() {
    return FloatingActionButton(
      heroTag: "history_btn",
      onPressed: () {
        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (context) {
            return HistorySheet(messages: _messages);
          },
        );
      },
      backgroundColor: Colors.white24,
      mini: true,
      child: const Icon(Icons.history, color: Colors.white),
    );
  }

  Widget _buildMicButton() {
    return GestureDetector(
      onPanStart: (_) {
        setState(() => _isMicButtonPressed = true);
        _startListening();
      },
      onPanEnd: (_) {
        setState(() => _isMicButtonPressed = false);
        _handleMicRelease();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: EdgeInsets.all(_isMicButtonPressed ? 24 : 20),
        decoration: BoxDecoration(
          color: _currentState == ConversationState.idle
              ? Colors.blueAccent
              : Colors.grey[800],
          shape: BoxShape.circle,
        ),
        child: const Icon(Icons.mic, color: Colors.white, size: 32),
      ),
    );
  }

  Widget _buildEndCallButton() {
    return FloatingActionButton(
      heroTag: "end_call_btn",
      onPressed: () => Navigator.of(context).pop(),
      backgroundColor: Colors.redAccent,
      child: const Icon(Icons.call_end, color: Colors.white),
    );
  }

  Color _getStateColor() {
    switch (_currentState) {
      case ConversationState.idle:
        return Colors.white54;
      case ConversationState.listening:
        return Colors.blueAccent;
      case ConversationState.thinking:
        return Colors.orangeAccent;
      case ConversationState.speaking:
        return Colors.greenAccent;
    }
  }

  IconData _getIconForState() {
    switch (_currentState) {
      case ConversationState.idle:
        return Icons.graphic_eq;
      case ConversationState.listening:
        return Icons.waves;
      case ConversationState.thinking:
        return Icons.hourglass_empty;
      case ConversationState.speaking:
        return Icons.hub_outlined;
    }
  }
}

class HistorySheet extends StatefulWidget {
  final List<(String, String, String)> messages;

  const HistorySheet({super.key, required this.messages});

  @override
  State<HistorySheet> createState() => _HistorySheetState();
}

class _HistorySheetState extends State<HistorySheet> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return makeDismissible(
      child: DraggableScrollableSheet(
        initialChildSize: 0.9,
        maxChildSize: 0.9,
        minChildSize: 0.5,
        builder: (_, controller) {
          return Container(
            decoration: const BoxDecoration(
              color: Color(0xFF1c1c1e),
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            child: Column(
              children: [
                Container(
                  width: 40,
                  height: 5,
                  margin: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.white30,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    controller: _scrollController,
                    itemCount: widget.messages.length,
                    itemBuilder: (context, index) {
                      final message = widget.messages[index];
                      return MessageBubble(
                        sender: message.$1,
                        original: message.$2,
                        translation: message.$3,
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget makeDismissible({required Widget child}) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => Navigator.of(context).pop(),
      child: GestureDetector(
        onTap: () {},
        child: child,
      ),
    );
  }
}

class MessageBubble extends StatelessWidget {
  final String sender;
  final String original;
  final String translation;

  const MessageBubble({
    super.key,
    required this.sender,
    required this.original,
    required this.translation,
  });

  @override
  Widget build(BuildContext context) {
    final settings = Provider.of<Settings>(context);
    final bool isUser = sender == 'User';
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.75,
        ),
        decoration: BoxDecoration(
          color: isUser ? Colors.blueAccent : Colors.grey[800],
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              original,
              style: const TextStyle(color: Colors.white, fontSize: 16),
            ),
            if (settings.showTranslations) const SizedBox(height: 5),
            if (settings.showTranslations)
              Text(
                translation,
                style: TextStyle(
                  color: Colors.white.withOpacity(0.8),
                  fontSize: 14,
                  fontStyle: FontStyle.italic,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
