import 'package:drift/drift.dart';
import 'package:jp_learning_app/utils/database.dart';
import 'package:jp_learning_app/utils/kana_to_romaji.dart';
import 'package:jp_transliterate/jp_transliterate.dart';

Future<void> _extractWordData(
    Database db, Map<String, dynamic> w, int lid) async {
  final bannedWords = ["@@", "", null];
  if (bannedWords.contains(_trimString(w["text"] ?? ""))) return;

  final word = WordsCompanion.insert(
      string: _trimString(w["text"] ?? ""),
      hiragana: _trimString(await _convertKanjiToHiragana(w["text"] ?? "")),
      translation: _trimString(w["translation"] ?? ""),
      type: _trimString(w["type"] ?? ""));
  await db.into(db.words).insert(word, mode: InsertMode.insertOrIgnore);

  await db.into(db.flashCards).insert(
      FlashCardsCompanion.insert(
          wid: word.string.value, state: 0, interval: 0, ef: 2.5),
      mode: InsertMode.insertOrIgnore);

  final lineWord = LineWordsCompanion.insert(lid: lid, wid: word.string.value);
  await db.into(db.lineWords).insert(lineWord, mode: InsertMode.insertOrIgnore);

  // Expand to ensure Kanji are only 1 character
  for (final k
      in List<String>.from(w["kanji"] ?? []).expand((e) => e.split(""))) {
    if (bannedWords.contains(k)) continue;
    if (!word.string.value.contains(k)) continue;
    if (KanaConverter.isHiragana(k)) continue;

    final kanji = KanjiCompanion.insert(string: k);
    await db.into(db.kanji).insert(kanji, mode: InsertMode.insertOrIgnore);

    final wordKanji = WordKanjiCompanion.insert(wid: word.string.value, kid: k);
    db.into(db.wordKanji).insert(wordKanji, mode: InsertMode.insertOrIgnore);
  }

  final children = List<Map<String, dynamic>>.from(w["nested"] ?? []);
  if (children.isEmpty) return;
  for (final child in children) {
    if (bannedWords.contains(_trimString(child["text"] ?? ""))) continue;
    await db.into(db.nestedWords).insert(
        NestedWordsCompanion.insert(
            parentWord: word.string.value, childWord: child["text"] ?? ""),
        mode: InsertMode.insertOrIgnore);
    await _extractWordData(db, child, lid);
  }
}

String _replaceNewLineCharacter(String string) {
  // Assume "@@" is the equivalent of "\n"
  return string.replaceAll(RegExp(r"\s*@@\s*"), "\n");
}

String _trimString(String string) {
  return string.replaceAll(RegExp(r"\s*@@\s*"), "").trim();
}

Future<String> _convertKanjiToHiragana(String kanji) async {
  return KanaConverter.replaceElongatedDotSymbol(
      (await JpTransliterate.transliterate(
              kanji: KanaConverter.convertKatakanaToHiragana(kanji)))
          .hiragana);
}

Future<void> convertGeminiResponseToData(
    Database db,
    Map<String, dynamic> geminiResponse,
    String name,
    List<(String, double, double)> subtitleData,
    int dailyFlashCardMinimum) async {
  final linesData =
      List<Map<String, dynamic>>.from(geminiResponse["lines"] ?? []);

  await db.transaction(() async {
    final sid = await db
        .into(db.subtitles)
        .insert(SubtitlesCompanion.insert(name: _trimString(name)));

    for (var i = 0; i < linesData.length; i++) {
      final line = linesData[i];
      final subtitle = subtitleData[i];
      final lid = await db.into(db.lines).insert(LinesCompanion.insert(
          string: _trimString(_replaceNewLineCharacter(line["text"] ?? "")),
          hiragana: _trimString(await _convertKanjiToHiragana(
              _replaceNewLineCharacter(line["text"] ?? ""))),
          translation:
              _trimString(_replaceNewLineCharacter(line["translation"] ?? "")),
          index: i,
          sid: sid,
          subtitleStartTime: subtitle.$2,
          subtitleEndTime: subtitle.$3));

      for (final w in line["words"] ?? []) {
        await _extractWordData(db, w, lid);
      }
    }

    // Activate Flash Cards if none are active
    await db.activateFlashCardsFirstTime(dailyFlashCardMinimum);
  });
}
