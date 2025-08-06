import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_flip_card/flutter_flip_card.dart';
import 'package:jp_learning_app/pages/word_detail.dart';
import 'package:jp_learning_app/utils/settings.dart';
import 'package:provider/provider.dart';
import 'package:jp_learning_app/utils/database.dart';
import 'package:jp_learning_app/utils/kana_to_romaji.dart';
import 'package:jp_learning_app/widgets/tts_button.dart';

class FlashCardsPage extends StatefulWidget {
  const FlashCardsPage({super.key});

  @override
  State<FlashCardsPage> createState() => _FlashCardsPageState();
}

class _FlashCardsPageState extends State<FlashCardsPage> {
  static const _flipDuration = 300;

  final _flipCardController = FlipCardController();

  late StreamSubscription<List<FlashCardWithWord>> streamSubscription;
  bool _isLoading = true;
  int? _wordsCount;
  FlashCardWithWord? _currentFlashCard;
  FlashCardWithWord? _nextFlashCard;
  int _flashCardsLeft = 0;

  bool _isFlipped = false;
  bool _hasGradedCurrentCard = false;

  Future<void> _toggleCardFlip() async {
    setState(() {
      _isFlipped = !_isFlipped;
    });
    await _flipCardController.flipcard();
  }

  Future<void> _gradeFlashcard(int grade) async {
    if (_currentFlashCard == null) return;

    final db = Provider.of<Database>(context, listen: false);
    await db.applyGradeToFlashCard(_currentFlashCard!.card, grade);

    setState(() {
      _hasGradedCurrentCard = true;
    });

    if (!_isFlipped) await _toggleCardFlip();
  }

  Future<void> _goToNextCard() async {
    if (_isFlipped) {
      _toggleCardFlip();
      await Future.delayed(const Duration(milliseconds: _flipDuration ~/ 2));
    }

    setState(() {
      _currentFlashCard = _nextFlashCard;
      _isFlipped = false;
      _hasGradedCurrentCard = false;
    });
  }

  @override
  void initState() {
    super.initState();
    final db = Provider.of<Database>(context, listen: false);
    streamSubscription = db.watchDueFlashCards().listen((f) async {
      setState(() {
        _nextFlashCard = f.firstOrNull;
        _currentFlashCard ??= _nextFlashCard;
        _isLoading = false;
        _flashCardsLeft = f.length;
      });
    });
    db.getAllWords().then((e) => setState(() {
          _wordsCount = e.length;
        }));
  }

  @override
  void dispose() {
    super.dispose();
    streamSubscription.cancel();
  }

  @override
  Widget build(BuildContext context) {
    final db = Provider.of<Database>(context, listen: false);
    return Scaffold(
      appBar: AppBar(
        title: Text(
            'Review ${_flashCardsLeft > 0 ? "$_flashCardsLeft " : ""}Flash Cards'),
      ),
      body: _isLoading || _wordsCount == null
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : (_currentFlashCard == null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: (_wordsCount ?? 0) > 0
                        ? Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text(
                                '🎉 No flash cards due right now!\nYou\'re all caught up. 🎉',
                                textAlign: TextAlign.center,
                                style: TextStyle(fontSize: 20),
                              ),
                              TextButton(
                                  onPressed: () => db.activateFlashCards(10),
                                  child: const Text("Add 10 new cards"))
                            ],
                          )
                        : const Text("No flash cards found."),
                  ),
                )
              : Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: FlipCard(
                          controller: _flipCardController,
                          frontWidget:
                              _buildFlashcardFront(_currentFlashCard!.word),
                          backWidget:
                              _buildFlashcardBack(_currentFlashCard!.word),
                          rotateSide: RotateSide.right,
                          animationDuration:
                              const Duration(milliseconds: _flipDuration),
                        ),
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        onPressed:
                            _hasGradedCurrentCard ? _toggleCardFlip : null,
                        icon: Icon(_isFlipped
                            ? Icons.flip_to_front
                            : Icons.flip_to_back),
                        label:
                            Text(_isFlipped ? 'Flip to Front' : 'Flip to Back'),
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 50),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                      const SizedBox(height: 16),
                      !_hasGradedCurrentCard
                          ? _buildGradingButtons()
                          : ElevatedButton.icon(
                              onPressed: () => _goToNextCard(),
                              icon: const Icon(Icons.arrow_forward),
                              label: const Text('Next Card in Queue'),
                              style: ElevatedButton.styleFrom(
                                minimumSize: const Size(double.infinity, 50),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12)),
                                padding:
                                    const EdgeInsets.symmetric(vertical: 12),
                              ),
                            ),
                    ],
                  ))),
    );
  }

  Widget _buildFlashcardFront(Word word) {
    final settings = Provider.of<Settings>(context, listen: false);
    return Card(
      color: Colors.grey.shade900,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 8,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Stack(
          alignment: Alignment.topLeft,
          children: [
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    word.string,
                    style: const TextStyle(
                        fontSize: 48, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  if (word.string != word.hiragana && settings.showHiragana)
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(
                        word.hiragana,
                        style: TextStyle(fontSize: 28, color: Colors.grey[400]),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  if (settings.showRomaji)
                    Padding(
                      padding: const EdgeInsets.only(top: 8.0),
                      child: Text(
                        KanaConverter.convertHiraganaToRomaji(word.hiragana),
                        style: TextStyle(fontSize: 24, color: Colors.grey[600]),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  const SizedBox(height: 16),
                  TtsButton(text: word.string),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Text(
                ([
                  "New",
                  "Learning",
                  "Reviewing"
                ][_currentFlashCard!.card.state])
                    .toString(),
                style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFlashcardBack(Word word) {
    return Card(
      color: Colors.grey.shade900,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      elevation: 8,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                word.translation,
                style:
                    const TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8.0),
              ActionChip(
                label: Text(word.string),
                avatar: const Icon(Icons.text_fields),
                onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (context) => WordDetailPage(word: word))),
                backgroundColor: Colors.grey.shade900,
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGradingButtons() {
    final settings = Provider.of<Settings>(context, listen: true);

    final List<Map<String, dynamic>> grades = [
      {'label': 'Blank', 'grade': 1, 'color': Colors.red},
      {'label': 'Forgot', 'grade': 2, 'color': Colors.orange},
      {'label': 'Hardly', 'grade': 3, 'color': Colors.yellow},
      {'label': 'Remembered', 'grade': 4, 'color': Colors.lightGreen},
      {'label': 'Too Easy', 'grade': 5, 'color': Colors.green},
    ];

    return Wrap(
      spacing: 12.0,
      runSpacing: 12.0,
      alignment: WrapAlignment.center,
      children: grades
          .expand((g) => [1, 5].contains(g['grade']) &&
                  settings.showSimpleFlashCards
              ? <Widget>[]
              : [
                  OutlinedButton(
                    onPressed: () async {
                      await _gradeFlashcard(g['grade'] as int);
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: g['color'] as Color,
                      side: BorderSide(color: g['color'] as Color, width: 2),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 12),
                    ),
                    child: Text(
                        settings.showSimpleFlashCards
                            ? g['label'] as String
                            : g['grade'].toString(),
                        style: const TextStyle(fontSize: 16)),
                  )
                ])
          .toList(),
    );
  }
}
