import 'dart:math';

import 'package:flutter/services.dart';

import 'gemini.dart';

class TranslationChunks {
  final int index;
  final List<String> chunk;

  const TranslationChunks(this.index, this.chunk);
}

Future<Map<String, dynamic>?> translateLines(
    List<String> lines, String apiKey) async {
  final query = await rootBundle.loadString("assets/read_sub_query.txt");
  const maxQueries = 15;
  const maxLines = 30;
  print("Lines Count: ${lines.length}");
  final splitSize = (lines.length / maxLines).ceil();
  print("Split Size: $splitSize");
  final splitDelta = (lines.length / splitSize).ceil();
  print("Split Delta: $splitDelta");
  final roundsCount = (splitSize / maxQueries).ceil();
  print("Expected Rounds Count: $roundsCount");
  final time = DateTime.now();

  final chunks = <TranslationChunks>[];
  for (var i = 0; i < splitSize; i++) {
    chunks.add(TranslationChunks(
        i,
        lines.sublist(
            i * splitDelta, min((i + 1) * splitDelta, lines.length))));
  }

  final datas = chunks.map((e) => {}).toList().cast<Map<String, dynamic>>();
  final timeQueue = <DateTime>[];
  while (chunks.isNotEmpty) {
    final roundSize = min(chunks.length, maxQueries);
    final roundChunks = chunks.sublist(0, roundSize);
    chunks.removeRange(0, roundSize);

    final jobs = roundChunks.map((e) => fetchGeminiResponse(query, apiKey,
        parameters: {
          "lines": e.chunk.map((l) => "\"$l\"").toList(),
          "count": e.chunk.length
        },
        version: ApiVersion.twoDotFiveLite));
    timeQueue.addAll(List.filled(roundSize, DateTime.now()));
    final responses =
        (await Future.wait(jobs)).map((e) => extractJsonResponse(e)).toList();

    for (var i = 0; i < roundSize; i++) {
      final data = responses[i];
      final chunk = roundChunks[i];
      if (data == null || data["lines"].length != chunk.chunk.length) {
        print("Chunk #${chunk.index} failed. Moving to the back of the queue.");
        chunks.add(chunk);
        continue;
      }
      datas[chunk.index] = data;
    }
    print("A round completed!");

    if (chunks.isNotEmpty) {
      final count = timeQueue.length + chunks.length;
      if (count <= maxQueries) {
        print("No conflicts; starting new round immediately.");
        continue;
      }
      final waitIndex = min(count - maxQueries, maxQueries);
      final waitTime = max(
          Duration.secondsPerMinute -
              DateTime.now().difference(timeQueue[waitIndex - 1]).inSeconds +
              5,
          0);
      print("Waiting $waitTime seconds as to not exceed Gemini API RPM limit.");
      await Future.delayed(Duration(seconds: waitTime));
      timeQueue.removeRange(0, waitIndex);
      print("Starting new round.");
    }
  }
  print(
      "Finished translating in ${DateTime.now().difference(time).inSeconds} seconds.");

  return {
    "lines": datas.expand((e) => e["lines"]).toList(),
  };
}

Future<Map<String, dynamic>?> generateGeminiExplanation(
    String line, List<String> grammarRules, String apiKey) async {
  final query =
      await rootBundle.loadString("assets/gemini_explanation_query.txt");
  final response = await fetchGeminiResponse(query, apiKey,
      parameters: {"line": line, "grammar_rules": grammarRules},
      version: ApiVersion.twoDotFive);
  return extractJsonResponse(response);
}

// Removed query rules:
// For the provided lines, everything inside a set of QUOTES is considered ONE SINGLE LINE. Example: ["a\nb", "c\nd", "e\nf"] only has THREE lines, "a\nb", "c\nd", and "e\nf".
// If a line contains a line break, handle it like you would a SINGULAR line regardless. Line breaks are ALWAYS a PART of the line itself.
// Do *NOT* REMOVE ANY \n or \" present in ANY line, you MUST keep it.
