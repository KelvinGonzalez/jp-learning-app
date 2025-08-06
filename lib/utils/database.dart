import 'dart:convert';
import 'dart:math';

import 'package:drift/drift.dart';
import 'package:flutter/material.dart' as material;
import 'package:jp_learning_app/utils/connection/connection.dart' as connection;

part 'database.g.dart';

class MostFrequentWordResult {
  final String text;
  final String translation;
  final int? usageCount;

  MostFrequentWordResult(
      {required this.text,
      required this.translation,
      required this.usageCount});
}

enum QuizQuestionType {
  word(icon: material.Icons.text_fields),
  kanji(icon: material.Icons.brush),
  grammar(icon: material.Icons.rule);

  final material.IconData icon;

  const QuizQuestionType({required this.icon});

  factory QuizQuestionType.fromName(String name) =>
      values.where((e) => e.name == name).first;
}

class QuizData {
  final int id;
  final List<QuizQuestionData> questions;

  const QuizData({required this.id, required this.questions});

  QuizQuestionType? get type {
    final type = questions.firstOrNull?.type;
    if (type == null || questions.any((e) => e.type != type)) {
      return null;
    }
    return type;
  }
}

class QuizQuestionData {
  final int id;
  final String question;
  final List<String> answers;
  final String correctAnswer;
  final String? selectedAnswer;
  final String reference;
  final QuizQuestionType type;

  QuizQuestionData(
      {required this.id,
      required this.question,
      required this.answers,
      required this.correctAnswer,
      required this.selectedAnswer,
      required this.reference,
      required this.type});

  factory QuizQuestionData.fromWordQuestion(WordQuizQuestion question) {
    final data = jsonDecode(question.question);
    return QuizQuestionData(
        id: question.id,
        question: data["question"],
        answers: List<String>.from(data["answers"]),
        correctAnswer: data["correct_answer"],
        selectedAnswer: question.selectedAnswer,
        reference: question.wid,
        type: QuizQuestionType.word);
  }

  factory QuizQuestionData.fromKanjiQuestion(KanjiQuizQuestion question) {
    final data = jsonDecode(question.question);
    return QuizQuestionData(
        id: question.id,
        question: data["question"],
        answers: List<String>.from(data["answers"]),
        correctAnswer: data["correct_answer"],
        selectedAnswer: question.selectedAnswer,
        reference: question.kid,
        type: QuizQuestionType.kanji);
  }

  factory QuizQuestionData.fromGrammarQuestion(GrammarQuizQuestion question) {
    final data = jsonDecode(question.question);
    return QuizQuestionData(
        id: question.id,
        question: data["question"],
        answers: List<String>.from(data["answers"]),
        correctAnswer: data["correct_answer"],
        selectedAnswer: question.selectedAnswer,
        reference: data["reference"],
        type: QuizQuestionType.grammar);
  }
}

class FlashCardWithWord {
  final FlashCard card;
  final Word word;

  FlashCardWithWord({required this.card, required this.word});
}

@DriftDatabase(tables: [
  Subtitles,
  Lines,
  Words,
  Kanji,
  NestedWords,
  LineWords,
  WordKanji,
  GrammarRules,
  GrammarRuleWords,
  WordGrammarModifications,
  Quizs,
  WordQuizQuestions,
  KanjiQuizQuestions,
  GrammarQuizQuestions,
  FlashCards,
  FlashCardDayLogs,
])
class Database extends _$Database {
  Database() : super(connection.connect());

  @override
  int get schemaVersion => 1;

  Stream<List<Subtitle>> watchAllSubtitles() {
    return (select(subtitles)
          ..orderBy([(s) => OrderingTerm(expression: s.name)]))
        .watch();
  }

  Stream<List<Line>> watchLinesForSubtitles(int subtitlesId) {
    return (select(lines)
          ..where((l) => l.sid.equals(subtitlesId))
          ..orderBy([
            (l) => OrderingTerm(expression: l.index),
          ]))
        .watch();
  }

  Stream<Line?> watchLineById(int lineId) {
    return (select(lines)..where((l) => l.id.equals(lineId)))
        .watchSingleOrNull();
  }

  Stream<List<Word>> watchWordsForLine(int lineId) {
    return (select(words).join([
      innerJoin(lineWords, lineWords.wid.equalsExp(words.string)),
    ])
          ..where(lineWords.lid.equals(lineId))
          ..orderBy([OrderingTerm(expression: words.string)]))
        .map((row) => row.readTable(words))
        .watch();
  }

  Future<void> updateLineGeminiExplanation(
      int lineId, String explanation) async {
    await (update(lines)..where((l) => l.id.equals(lineId))).write(
      LinesCompanion(geminiExplanation: Value(explanation)),
    );
  }

  Future<bool> deleteSubtitles(int subtitlesId) async {
    return await transaction(() async {
      final linesToDelete =
          await (select(lines)..where((l) => l.sid.equals(subtitlesId))).get();

      final List<int> lineIdsToDelete =
          linesToDelete.map((line) => line.id).toList();

      if (lineIdsToDelete.isNotEmpty) {
        await (delete(lineWords)..where((lw) => lw.lid.isIn(lineIdsToDelete)))
            .go();
      }

      await (delete(lines)..where((l) => l.sid.equals(subtitlesId))).go();

      final int deletedSubtitlesCount = await (delete(subtitles)
            ..where((s) => s.id.equals(subtitlesId)))
          .go();

      return deletedSubtitlesCount > 0;
    });
  }

  Stream<List<KanjiData>> watchKanjiForWord(String wordText) {
    return (select(kanji).join([
      innerJoin(wordKanji, wordKanji.kid.equalsExp(kanji.string)),
    ])
          ..where(wordKanji.wid.equals(wordText))
          ..orderBy([OrderingTerm(expression: kanji.string)]))
        .map((row) => row.readTable(kanji))
        .watch();
  }

  Stream<List<Line>> watchLinesContainingWord(String wordText) {
    return (select(lines).join([
      innerJoin(lineWords, lineWords.lid.equalsExp(lines.id)),
    ])
          ..where(lineWords.wid.equals(wordText))
          ..orderBy([
            OrderingTerm(expression: lines.string.length),
            OrderingTerm(expression: lines.string)
          ]))
        .map((row) => row.readTable(lines))
        .watch();
  }

  Stream<KanjiData?> watchKanjiByText(String kanjiText) {
    return (select(kanji)..where((k) => k.string.equals(kanjiText)))
        .watchSingleOrNull();
  }

  Stream<List<Word>> watchWordsContainingKanji(String kanjiText) {
    return (select(words).join([
      innerJoin(wordKanji, wordKanji.wid.equalsExp(words.string)),
    ])
          ..where(wordKanji.kid.equals(kanjiText))
          ..orderBy([OrderingTerm(expression: words.string)]))
        .map((row) => row.readTable(words))
        .watch();
  }

  Future<Word?> getWordByText(String wordText) {
    return (select(words)..where((w) => w.string.equals(wordText)))
        .getSingleOrNull();
  }

  Future<MostFrequentWordResult?> getMostFrequentWordContainingKanji(
      String kanjiText) async {
    final query = customSelect(
      '''
      SELECT
          w.string,
          w.translation,
          COUNT(lw.wid) AS usage_count
      FROM
          words AS w
      INNER JOIN
          word_kanji AS wk ON w.string = wk.wid
      LEFT JOIN -- Use LEFT JOIN to include words that might not be in any line yet
          line_words AS lw ON w.string = lw.wid
      WHERE
          wk.kid = ?
      GROUP BY
          w.string, w.translation
      ORDER BY
          usage_count DESC, length(w.string) ASC
      LIMIT 1;
      ''',
      variables: [Variable.withString(kanjiText)],
      readsFrom: {words, wordKanji, lineWords},
    );

    final result = await query.getSingleOrNull();

    if (result != null) {
      return MostFrequentWordResult(
        text: result.read<String>('string'),
        translation: result.read<String>('translation'),
        usageCount: result.read<int>('usage_count'),
      );
    }

    return null;
  }

  Stream<List<Word>> watchChildWordsForParent(String parentWordText) {
    return (select(words).join([
      innerJoin(nestedWords, nestedWords.childWord.equalsExp(words.string)),
    ])
          ..where(nestedWords.parentWord.equals(parentWordText))
          ..orderBy([OrderingTerm(expression: nestedWords.childWord)]))
        .map((row) => row.readTable(words))
        .watch();
  }

  Stream<List<Word>> watchParentWordsForChild(String childWordText) {
    return (select(words).join([
      innerJoin(nestedWords, nestedWords.parentWord.equalsExp(words.string)),
    ])
          ..where(nestedWords.childWord.equals(childWordText))
          ..orderBy([OrderingTerm(expression: nestedWords.parentWord)]))
        .map((row) => row.readTable(words))
        .watch();
  }

  Future<void> writeGeminiExplanationResult(
      Map<String, dynamic> result, int lineId) async {
    final rules = List<Map<String, dynamic>>.from(result["grammar_rules"]);
    final words = List<Map<String, dynamic>>.from(result["words"]);

    for (final rule in rules) {
      final gid = await into(grammarRules).insert(
          GrammarRulesCompanion.insert(
              name: rule["name"], description: rule["description"]),
          mode: InsertMode.insertOrIgnore);
      final necessaryWords = List<String>.from(rule["necessary_words"]);
      for (final word in necessaryWords) {
        await into(grammarRuleWords).insert(
            GrammarRuleWordsCompanion.insert(gid: gid, wid: word),
            mode: InsertMode.insertOrIgnore);
      }
    }

    await updateLineGeminiExplanation(lineId, jsonEncode(words));

    final allRules = await getAllGrammarRules();
    final ruleNameToIdMap = {for (var rule in allRules) rule.name: rule.id};

    for (final word in words) {
      final rules = List<String>.from(word["grammar_rules"]);
      for (final rule in rules) {
        final gid = ruleNameToIdMap[rule];
        if (gid == null) continue;
        await into(wordGrammarModifications).insert(
            WordGrammarModificationsCompanion.insert(
                gid: gid, wid: word["text"]),
            mode: InsertMode.insertOrIgnore);
      }
    }
  }

  Stream<List<KanjiData>> watchAllKanji() {
    final query = customSelect(
      '''
      SELECT
          k.string,
          COUNT(DISTINCT lw.lid) AS popularity_count
      FROM
          kanji AS k
      LEFT JOIN
          word_kanji AS wk ON k.string = wk.kid
      LEFT JOIN
          line_words AS lw ON wk.wid = lw.wid
      GROUP BY
          k.string
      ORDER BY
          popularity_count DESC, k.string ASC;
      ''',
      readsFrom: {kanji, wordKanji, lineWords},
    );

    return query.map((row) {
      return KanjiData(
        string: row.read<String>('string'),
      );
    }).watch();
  }

  Word _getWordFromRow(QueryRow row) => Word(
        string: row.read<String>('string'),
        hiragana: row.read<String>('hiragana'),
        translation: row.read<String>('translation'),
        type: row.read<String>('type'),
      );

  KanjiData _getKanjiFromRow(QueryRow row) =>
      KanjiData(string: row.read<String>('string'));

  GrammarRule _getGrammarRuleFromRow(QueryRow row) => GrammarRule(
        id: row.read<int>('id'),
        name: row.read<String>('name'),
        description: row.read<String>('description'),
      );

  Future<List<Word>> getAllWords() {
    final query = customSelect(
      '''
      SELECT
          w.string,
          w.hiragana,
          w.translation,
          w.type,
          COUNT(lw.lid) AS popularity_count
      FROM
          words AS w
      LEFT JOIN
          line_words AS lw ON w.string = lw.wid
      GROUP BY
          w.string, w.hiragana, w.translation, w.type
      ORDER BY
          popularity_count DESC, w.string ASC;
      ''',
      readsFrom: {words, lineWords},
    );

    return query.map((row) => _getWordFromRow(row)).get();
  }

  Stream<List<GrammarRule>> watchAllGrammarRules() {
    return (select(grammarRules)
          ..orderBy([(g) => OrderingTerm(expression: g.name)]))
        .watch();
  }

  Future<List<GrammarRule>> getAllGrammarRules() {
    return select(grammarRules).get();
  }

  Future<Map<String, int>> getGrammarRulesMap() async {
    final rules = await getAllGrammarRules();
    return {for (final rule in rules) rule.name: rule.id};
  }

  Stream<List<Word>> watchWordsForGrammarRule(int grammarRuleId) {
    return (select(words).join([
      innerJoin(grammarRuleWords, grammarRuleWords.wid.equalsExp(words.string)),
    ])
          ..where(grammarRuleWords.gid.equals(grammarRuleId))
          ..orderBy([OrderingTerm(expression: words.string)]))
        .map((row) => row.readTable(words))
        .watch();
  }

  Stream<List<GrammarRule>> watchGrammarRulesForWord(String wordText) {
    return (select(grammarRules).join([
      innerJoin(
          grammarRuleWords, grammarRuleWords.gid.equalsExp(grammarRules.id)),
    ])
          ..where(grammarRuleWords.wid.equals(wordText))
          ..orderBy([OrderingTerm(expression: grammarRules.name)]))
        .map((row) => row.readTable(grammarRules))
        .watch();
  }

  Stream<List<GrammarRule>> watchGrammarModificationsForWord(String wordText) {
    return (select(grammarRules).join([
      innerJoin(wordGrammarModifications,
          wordGrammarModifications.gid.equalsExp(grammarRules.id)),
    ])
          ..where(wordGrammarModifications.wid.equals(wordText))
          ..orderBy([OrderingTerm(expression: grammarRules.name)]))
        .map((row) => row.readTable(grammarRules))
        .watch();
  }

  Stream<List<QuizData>> watchAllWordQuizzes() {
    final quizzes = (select(quizs).join([
      innerJoin(wordQuizQuestions, wordQuizQuestions.qid.equalsExp(quizs.id))
    ])
          ..orderBy([
            OrderingTerm(expression: quizs.id, mode: OrderingMode.desc),
            OrderingTerm(expression: wordQuizQuestions.id)
          ]))
        .watch();
    return quizzes.map((questions) {
      final quizMap = <int, List<QuizQuestionData>>{};
      for (final q in questions) {
        final qid = q.readTable(quizs).id;
        final question = q.readTable(wordQuizQuestions);
        quizMap[qid] ??= <QuizQuestionData>[];
        quizMap[qid]!.add(QuizQuestionData.fromWordQuestion(question));
      }
      return quizMap.entries
          .map((e) => QuizData(id: e.key, questions: e.value))
          .toList();
    });
  }

  Stream<List<QuizData>> watchAllKanjiQuizzes() {
    final quizzes = (select(quizs).join([
      innerJoin(kanjiQuizQuestions, kanjiQuizQuestions.qid.equalsExp(quizs.id))
    ])
          ..orderBy([
            OrderingTerm(expression: quizs.id, mode: OrderingMode.desc),
            OrderingTerm(expression: kanjiQuizQuestions.id)
          ]))
        .watch();
    return quizzes.map((questions) {
      final quizMap = <int, List<QuizQuestionData>>{};
      for (final q in questions) {
        final qid = q.readTable(quizs).id;
        final question = q.readTable(kanjiQuizQuestions);
        quizMap[qid] ??= <QuizQuestionData>[];
        quizMap[qid]!.add(QuizQuestionData.fromKanjiQuestion(question));
      }
      return quizMap.entries
          .map((e) => QuizData(id: e.key, questions: e.value))
          .toList();
    });
  }

  Stream<List<QuizData>> watchAllGrammarQuizzes() {
    final quizzes = (select(quizs).join([
      innerJoin(
          grammarQuizQuestions, grammarQuizQuestions.qid.equalsExp(quizs.id))
    ])
          ..orderBy([
            OrderingTerm(expression: quizs.id, mode: OrderingMode.desc),
            OrderingTerm(expression: grammarQuizQuestions.id)
          ]))
        .watch();
    return quizzes.map((questions) {
      final quizMap = <int, List<QuizQuestionData>>{};
      for (final q in questions) {
        final qid = q.readTable(quizs).id;
        final question = q.readTable(grammarQuizQuestions);
        quizMap[qid] ??= <QuizQuestionData>[];
        quizMap[qid]!.add(QuizQuestionData.fromGrammarQuestion(question));
      }
      return quizMap.entries
          .map((e) => QuizData(id: e.key, questions: e.value))
          .toList();
    });
  }

  Stream<List<QuizData>> watchAllQuizzes(QuizQuestionType type) {
    switch (type) {
      case QuizQuestionType.word:
        return watchAllWordQuizzes();
      case QuizQuestionType.kanji:
        return watchAllKanjiQuizzes();
      case QuizQuestionType.grammar:
        return watchAllGrammarQuizzes();
    }
  }

  Stream<QuizData> watchDataForQuiz(int quizId, QuizQuestionType type) {
    switch (type) {
      case QuizQuestionType.word:
        final quizzes = (select(quizs).join([
          innerJoin(
              wordQuizQuestions, wordQuizQuestions.qid.equalsExp(quizs.id))
        ])
              ..where(quizs.id.equals(quizId))
              ..orderBy([OrderingTerm(expression: wordQuizQuestions.id)]))
            .watch();
        return quizzes.map((questions) {
          final questionDatas = <QuizQuestionData>[];
          for (final q in questions) {
            questionDatas.add(QuizQuestionData.fromWordQuestion(
                q.readTable(wordQuizQuestions)));
          }
          return QuizData(id: quizId, questions: questionDatas);
        });
      case QuizQuestionType.kanji:
        final quizzes = (select(quizs).join([
          innerJoin(
              kanjiQuizQuestions, kanjiQuizQuestions.qid.equalsExp(quizs.id))
        ])
              ..where(quizs.id.equals(quizId))
              ..orderBy([OrderingTerm(expression: kanjiQuizQuestions.id)]))
            .watch();
        return quizzes.map((questions) {
          final questionDatas = <QuizQuestionData>[];
          for (final q in questions) {
            questionDatas.add(QuizQuestionData.fromKanjiQuestion(
                q.readTable(kanjiQuizQuestions)));
          }
          return QuizData(id: quizId, questions: questionDatas);
        });
      case QuizQuestionType.grammar:
        final quizzes = (select(quizs).join([
          innerJoin(grammarQuizQuestions,
              grammarQuizQuestions.qid.equalsExp(quizs.id))
        ])
              ..where(quizs.id.equals(quizId))
              ..orderBy([OrderingTerm(expression: grammarQuizQuestions.id)]))
            .watch();
        return quizzes.map((questions) {
          final questionDatas = <QuizQuestionData>[];
          for (final q in questions) {
            questionDatas.add(QuizQuestionData.fromGrammarQuestion(
                q.readTable(grammarQuizQuestions)));
          }
          return QuizData(id: quizId, questions: questionDatas);
        });
    }
  }

  Future<List<Word>> getRandomWords(int count) {
    return (select(words)
          ..orderBy([(_) => OrderingTerm.random()])
          ..limit(count))
        .get();
  }

  Future<List<KanjiData>> getRandomKanji(int count) {
    return (select(kanji)
          ..orderBy([(_) => OrderingTerm.random()])
          ..limit(count))
        .get();
  }

  Future<List<GrammarRule>> getRandomGrammarRules(int count) {
    return (select(grammarRules)
          ..orderBy([(_) => OrderingTerm.random()])
          ..limit(count))
        .get();
  }

  Future<int> writeQuiz(
      Map<String, dynamic> quizData, QuizQuestionType type) async {
    final rulesMap = await getGrammarRulesMap();
    return transaction(() async {
      final qid = await into(quizs).insert(QuizsCompanion.insert());
      for (final question
          in List<Map<String, dynamic>>.from(quizData["questions"] ?? [])
            ..shuffle()) {
        question["answers"] = List<String>.from(question["answers"])..shuffle();
        switch (type) {
          case QuizQuestionType.word:
            await into(wordQuizQuestions).insert(
                WordQuizQuestionsCompanion.insert(
                    qid: qid,
                    wid: question["reference"],
                    question: jsonEncode(question)));
            break;
          case QuizQuestionType.kanji:
            await into(kanjiQuizQuestions).insert(
                KanjiQuizQuestionsCompanion.insert(
                    qid: qid,
                    kid: question["reference"],
                    question: jsonEncode(question)));
            break;
          case QuizQuestionType.grammar:
            final gid = rulesMap[question["reference"]];
            if (gid == null) break;
            await into(grammarQuizQuestions).insert(
                GrammarQuizQuestionsCompanion.insert(
                    qid: qid, gid: gid, question: jsonEncode(question)));
            break;
        }
      }
      return qid;
    });
  }

  Future<void> updateQuestionSelectedAnswer(
      int id, String value, QuizQuestionType type) async {
    switch (type) {
      case QuizQuestionType.word:
        await (update(wordQuizQuestions)..where((wqq) => wqq.id.equals(id)))
            .write(WordQuizQuestionsCompanion(selectedAnswer: Value(value)));
      case QuizQuestionType.kanji:
        await (update(kanjiQuizQuestions)..where((kqq) => kqq.id.equals(id)))
            .write(KanjiQuizQuestionsCompanion(selectedAnswer: Value(value)));
      case QuizQuestionType.grammar:
        await (update(grammarQuizQuestions)..where((gqq) => gqq.id.equals(id)))
            .write(GrammarQuizQuestionsCompanion(selectedAnswer: Value(value)));
    }
  }

  Stream<List<Word>> watchWordsForQuiz(int quizId) {
    return customSelect(
      """
      SELECT DISTINCT w.* FROM word_quiz_questions q
      INNER JOIN words w on w.string = q.wid
      WHERE q.qid = ?
      ORDER BY w.string
      """,
      variables: [Variable.withInt(quizId)],
      readsFrom: {words, wordQuizQuestions},
    ).map((row) => _getWordFromRow(row)).watch();
  }

  Stream<List<KanjiData>> watchKanjiForQuiz(int quizId) {
    return customSelect(
      """
      SELECT DISTINCT k.* FROM kanji_quiz_questions q
      INNER JOIN kanji k on k.string = q.kid
      WHERE q.qid = ?
      ORDER BY k.string
      """,
      variables: [Variable.withInt(quizId)],
      readsFrom: {kanji, kanjiQuizQuestions},
    ).map((row) => _getKanjiFromRow(row)).watch();
  }

  Stream<List<GrammarRule>> watchGrammarRulesForQuiz(int quizId) {
    return customSelect(
      """
      SELECT DISTINCT gr.* FROM grammar_quiz_questions q
      INNER JOIN grammar_rules gr on gr.id = q.gid
      WHERE q.qid = ?
      ORDER BY gr.name
      """,
      variables: [Variable.withInt(quizId)],
      readsFrom: {grammarRules, grammarQuizQuestions},
    ).map((row) => _getGrammarRuleFromRow(row)).watch();
  }

  Stream<List<QuizQuestionData>> watchQuestionsForWord(String wordId) {
    return (select(wordQuizQuestions)..where((wqq) => wqq.wid.equals(wordId)))
        .map((wqq) => QuizQuestionData.fromWordQuestion(wqq))
        .watch();
  }

  Stream<List<QuizQuestionData>> watchQuestionsForKanji(String kanjiId) {
    return (select(kanjiQuizQuestions)..where((kqq) => kqq.kid.equals(kanjiId)))
        .map((kqq) => QuizQuestionData.fromKanjiQuestion(kqq))
        .watch();
  }

  Stream<List<QuizQuestionData>> watchQuestionsForGrammarRule(
      int grammarRuleId) {
    return (select(grammarQuizQuestions)
          ..where((gqq) => gqq.gid.equals(grammarRuleId)))
        .map((gqq) => QuizQuestionData.fromGrammarQuestion(gqq))
        .watch();
  }

  Future<List<String>> getNonActivatedWords(int limit) {
    final query = customSelect(
      '''
      SELECT
          fc.wid AS wid,
          COUNT(lw.lid) AS popularity_count
      FROM
          flash_cards AS fc
      LEFT JOIN
          line_words AS lw ON fc.wid = lw.wid
      WHERE
          fc.due_date IS NULL
      GROUP BY
          fc.wid
      ORDER BY
          popularity_count DESC, fc.wid ASC
      LIMIT ?
      ''',
      readsFrom: {lineWords, flashCards},
      variables: [Variable(limit)],
    );

    return query.map((row) => row.read<String>("wid")).get();
  }

  Future<int> activateFlashCards([int maxFlashCards = 20]) async {
    final dueCards = await getDueFlashCards();
    final activateCount = max(0, maxFlashCards - dueCards.length);
    if (activateCount <= 0) return 0;

    final wordsToActivate = await getNonActivatedWords(activateCount);
    await (update(flashCards)..where((card) => card.wid.isIn(wordsToActivate)))
        .write(
      FlashCardsCompanion(
        dueDate: Value(DateTime.now()),
      ),
    );

    final count = wordsToActivate.length;
    print("Activated ${count} flash cards.");
    return count;
  }

  Future<bool> activateFlashCardsFirstTime(int dailyFlashCardMinimum) async {
    final activatedCards = await (select(flashCards)
          ..where((card) => card.dueDate.isNotNull()))
        .get();
    if (activatedCards.isNotEmpty) {
      return false;
    }

    final count = await activateFlashCards(dailyFlashCardMinimum);
    await into(flashCardDayLogs).insert(
        FlashCardDayLogsCompanion.insert(
            day: _getStartOfToday(), completed: false),
        mode: InsertMode.insertOrIgnore);

    return count > 0;
  }

  DateTime _getStartOfToday() {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  DateTime _getStartOfTomorrow() {
    return _getStartOfToday().add(const Duration(days: 1));
  }

  Stream<List<FlashCardWithWord>> watchDueFlashCards() {
    final query = select(flashCards).join([
      innerJoin(words, words.string.equalsExp(flashCards.wid)),
    ])
      ..where(flashCards.dueDate.isNotNull() &
          flashCards.dueDate.isSmallerThanValue(_getStartOfTomorrow()))
      ..orderBy([
        OrderingTerm.asc(flashCards.state),
        OrderingTerm.asc(flashCards.interval),
        OrderingTerm.asc(flashCards.dueDate),
        OrderingTerm.asc(flashCards.wid),
      ]);

    return query.watch().map((rows) {
      return rows.map((row) {
        return FlashCardWithWord(
            card: row.readTable(flashCards), word: row.readTable(words));
      }).toList();
    });
  }

  Future<List<FlashCardWithWord>> getDueFlashCards() {
    return watchDueFlashCards().first;
  }

  Future<int> activateDailyFlashCards(int dailyFlashCardMinimum) async {
    final day = _getStartOfToday();
    final log = await (select(flashCardDayLogs)
          ..where((l) => l.day.equals(day)))
        .getSingleOrNull();
    if (log != null) return 0;
    final count = await activateFlashCards(dailyFlashCardMinimum);
    await into(flashCardDayLogs).insert(
        FlashCardDayLogsCompanion.insert(day: day, completed: false),
        mode: InsertMode.insertOrIgnore);
    return count;
  }

  Future<void> markFlashCardDay() async {
    final today = _getStartOfToday();
    await (update(flashCardDayLogs)..where((l) => l.day.equals(today)))
        .write(const FlashCardDayLogsCompanion(completed: Value(true)));
  }

  DateTime _nowPlusInterval(double intervalInDays) =>
      DateTime.now().add(Duration(
          days: intervalInDays.toInt(),
          hours: ((intervalInDays - intervalInDays.toInt()) * 24).toInt()));

  Future<void> applyGradeToFlashCard(FlashCard flashCard, int grade) async {
    final query = update(flashCards)..where((c) => c.id.equals(flashCard.id));
    if (flashCard.state != 2) {
      // Learning phase
      switch (grade) {
        case 1:
          const interval = 0.0;
          await query.write(FlashCardsCompanion(
              state: const Value(1),
              interval: const Value(interval),
              dueDate: Value(_nowPlusInterval(interval))));
          break;
        case 2:
          final interval = min(flashCard.interval, 1.0);
          await query.write(FlashCardsCompanion(
              state: const Value(1),
              interval: Value(interval),
              dueDate: Value(_nowPlusInterval(interval))));
          break;
        case 3:
          final interval = max(flashCard.interval, 1.0);
          await query.write(FlashCardsCompanion(
              state: const Value(1),
              interval: Value(interval),
              dueDate: Value(_nowPlusInterval(interval))));
          break;
        case 4:
          final interval = flashCard.interval < 2
              ? 2.0
              : (flashCard.interval < 3 ? 3.0 : 5.0);
          final state = interval < 5 ? 1 : 2;
          await query.write(FlashCardsCompanion(
              state: Value(state),
              interval: Value(interval),
              dueDate: Value(_nowPlusInterval(interval))));
          break;
        case 5:
          await query.write(FlashCardsCompanion(
              state: const Value(2),
              interval: const Value(7),
              dueDate: Value(_nowPlusInterval(7))));
          break;
      }
    } else {
      // Review phase
      const minEf = 1.5;
      switch (grade) {
        case 1:
          const interval = 0.0;
          await query.write(FlashCardsCompanion(
              state: const Value(1),
              interval: const Value(interval),
              ef: Value(max(minEf, flashCard.ef - 0.2)),
              dueDate: Value(_nowPlusInterval(interval))));
          break;
        case 2:
          const interval = 1.0;
          await query.write(FlashCardsCompanion(
              state: const Value(1),
              interval: const Value(interval),
              ef: Value(max(minEf, flashCard.ef - 0.1)),
              dueDate: Value(_nowPlusInterval(interval))));
          break;
        case 3:
          final interval = flashCard.interval * 1.2;
          await query.write(FlashCardsCompanion(
              interval: Value(interval),
              ef: Value(max(minEf, flashCard.ef - 0.1)),
              dueDate: Value(_nowPlusInterval(interval))));
          break;
        case 4:
          final interval = flashCard.interval * flashCard.ef;
          await query.write(FlashCardsCompanion(
              interval: Value(interval),
              dueDate: Value(_nowPlusInterval(interval))));
          break;
        case 5:
          final interval = flashCard.interval * flashCard.ef * 1.5;
          await query.write(FlashCardsCompanion(
              interval: Value(interval),
              ef: Value(flashCard.ef + 0.2),
              dueDate: Value(_nowPlusInterval(interval))));
          break;
      }
    }
    final dueCards = await getDueFlashCards();
    if (dueCards.isEmpty) markFlashCardDay();
  }
}

// Subtitles: {"id": autoincr(id), "name": str}
class Subtitles extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().withLength(min: 1, max: 255)();
}

// Lines: {"id": autoincr(id), "string": str, "hiragana": str, "translation": str, "index": int, "eid": FK(Subtitles), "gemini_explanation": str}
class Lines extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get string => text()();
  TextColumn get hiragana => text()();
  TextColumn get translation => text()();
  IntColumn get index => integer()();
  IntColumn get sid => integer().references(Subtitles, #id)();
  TextColumn get geminiExplanation => text().nullable()();
  RealColumn get subtitleStartTime => real()();
  RealColumn get subtitleEndTime => real()();
}

// Words: {"string": str(id), "hiragana": str, "type": str}
class Words extends Table {
  TextColumn get string => text()();
  TextColumn get hiragana => text()();
  TextColumn get translation => text()();
  TextColumn get type => text()();

  @override
  Set<Column> get primaryKey => {string};
}

// Kanji: {"string": str(id)}
class Kanji extends Table {
  TextColumn get string => text()();

  @override
  Set<Column> get primaryKey => {string};
}

// LineWords: {"id": Tuple[lid, wid], "lid": FK(Lines), "wid": FK(Words)}
class LineWords extends Table {
  IntColumn get lid => integer().references(Lines, #id)();
  TextColumn get wid => text().references(Words, #string)();

  @override
  Set<Column> get primaryKey => {lid, wid};
}

// NestedWords: {"id": Tuple[pid, cid], "pid": FK(Words), "cid": FK(Words)}
// This implies a relationship where a word can "contain" or "be nested within" another word.
class NestedWords extends Table {
  @ReferenceName('parentNestedWords')
  TextColumn get parentWord => text().references(Words, #string).named('pid')();

  @ReferenceName('childNestedWords')
  TextColumn get childWord => text().references(Words, #string).named('cid')();

  @override
  Set<Column> get primaryKey => {parentWord, childWord};
}

// WordKanji: {"id": Tuple[wid, kid], "wid": FK(Words), "kid": FK(Kanji)}
class WordKanji extends Table {
  TextColumn get wid => text().references(Words, #string)();
  TextColumn get kid => text().references(Kanji, #string)();

  @override
  Set<Column> get primaryKey => {wid, kid};
}

// GrammarRules: {"id": autoincr(id), "name": str, "description": str}
class GrammarRules extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text().unique()();
  TextColumn get description => text()();
}

// GrammarRuleWords: {"id": Tuple[gid, wid], "gid": FK(GrammarRules), "wid": FK(Words)}
class GrammarRuleWords extends Table {
  IntColumn get gid => integer().references(GrammarRules, #id)();
  TextColumn get wid => text().references(Words, #string)();

  @override
  Set<Column> get primaryKey => {gid, wid};
}

// WordGrammarModifications: {"id": Tuple[gid, wid], "gid": FK(GrammarRules), "wid": FK(Words)}
class WordGrammarModifications extends Table {
  IntColumn get gid => integer().references(GrammarRules, #id)();
  TextColumn get wid => text().references(Words, #string)();

  @override
  Set<Column> get primaryKey => {gid, wid};
}

class Quizs extends Table {
  IntColumn get id => integer().autoIncrement()();
}

class WordQuizQuestions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get qid => integer().references(Quizs, #id)();
  TextColumn get wid => text().references(Words, #string)();
  // {"question": str, "answers": list[str], "correct_answer": str}
  TextColumn get question => text()();
  TextColumn get selectedAnswer => text().nullable()();
}

class KanjiQuizQuestions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get qid => integer().references(Quizs, #id)();
  TextColumn get kid => text().references(Kanji, #string)();
  // {"question": str, "answers": list[str], "correct_answer": str}
  TextColumn get question => text()();
  TextColumn get selectedAnswer => text().nullable()();
}

class GrammarQuizQuestions extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get qid => integer().references(Quizs, #id)();
  IntColumn get gid => integer().references(GrammarRules, #id)();
  // {"question": str, "answers": list[str], "correct_answer": str}
  TextColumn get question => text()();
  TextColumn get selectedAnswer => text().nullable()();
}

class FlashCards extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get wid => text().unique().references(Words, #string)();
  IntColumn get state => integer()();
  RealColumn get interval => real()();
  RealColumn get ef => real()();
  DateTimeColumn get dueDate => dateTime().nullable()();
}

class FlashCardDayLogs extends Table {
  DateTimeColumn get day => dateTime()();
  BoolColumn get completed => boolean()();

  @override
  Set<Column> get primaryKey => {day};
}
