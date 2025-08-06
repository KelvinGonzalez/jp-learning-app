import 'package:flutter/foundation.dart';
import 'package:file_picker/file_picker.dart';
import 'package:jp_learning_app/utils/data.dart';
import 'package:jp_learning_app/utils/database.dart';
import 'dart:convert';

import 'package:jp_learning_app/utils/io.dart';
import 'package:jp_learning_app/utils/settings.dart';
import 'package:jp_learning_app/utils/translate.dart';

Future<String> _readPlatformFileContentAsString(PlatformFile file) async {
  if (file.bytes != null) {
    return utf8.decode(file.bytes!);
  } else {
    throw Exception('No readable content or path from selected file.');
  }
}

class SubtitleProcessingManager extends ChangeNotifier {
  final Database _db;

  String _statusMessage = 'Ready to process subtitles.';
  bool _isProcessing = false;

  String get statusMessage => _statusMessage;
  bool get isProcessing => _isProcessing;

  SubtitleProcessingManager(this._db);

  void updateStatus(String message) {
    _statusMessage = message;
    notifyListeners();
  }

  void _setProcessing(bool processing) {
    _isProcessing = processing;
    notifyListeners();
  }

  /// Initiates the subtitle file processing in the background.
  ///
  /// Takes the [PlatformFile] selected by the user.
  Future<void> processSrtFile(PlatformFile srtFile, Settings settings) async {
    if (_isProcessing) {
      updateStatus('Already processing a file. Please wait.');
      return;
    }

    _setProcessing(true);
    updateStatus('Starting processing for ${srtFile.name}...');

    try {
      // 1. Read SRT content from PlatformFile (cross-platform)
      final String srtContent = await _readPlatformFileContentAsString(srtFile);
      updateStatus('File content read. Parsing SRT lines...');

      // 2. Parse SRT text lines (expects String content, NOT filePath)
      final List<(String, double, double)> srtLines =
          await readSrtTextLines(srtContent);
      updateStatus('SRT lines parsed. Translating lines...');

      // 3. Translate lines with Gemini
      Map<String, dynamic>? geminiResponse = await translateLines(
          srtLines.map((e) => e.$1.replaceAll("\n", "@@")).toList(),
          settings.geminiKey);
      if (geminiResponse == null) {
        throw Exception('Translation failed or returned no data.');
      }
      updateStatus('Translation complete. Saving to database...');

      // 4. Convert Gemini response to database companions and save
      final name = srtFile.name.replaceAll('.srt', '');
      await convertGeminiResponseToData(
          _db, geminiResponse, name, srtLines, settings.dailyFlashCardMinimum);
      updateStatus('Subtitles file "$name" added successfully!');
    } catch (e) {
      updateStatus('Error processing file: $e');
      print('Error in SubtitleProcessingManager: $e');
    } finally {
      _setProcessing(false);
    }
  }
}
