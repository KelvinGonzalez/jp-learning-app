List<double> parseSubtitleTimeRange(String timeRangeString) {
  if (timeRangeString.isEmpty) {
    return [];
  }

  final parts = timeRangeString.split(' --> ');
  if (parts.length != 2) {
    print(
        'Invalid time range format: "$timeRangeString". Expected "HH:MM:SS,ms --> HH:MM:SS,ms"');
    return [];
  }

  final startTimeStr = parts[0];
  final endTimeStr = parts[1];

  double? parseTimeToSeconds(String timeString) {
    try {
      final timeParts = timeString.split(',');
      if (timeParts.length != 2) {
        print('Invalid time format: "$timeString". Expected "HH:MM:SS,ms"');
        return null;
      }

      final hms = timeParts[0].split(':');
      if (hms.length != 3) {
        print('Invalid HH:MM:SS format: "${timeParts[0]}".');
        return null;
      }

      final hours = int.parse(hms[0]);
      final minutes = int.parse(hms[1]);
      final seconds = int.parse(hms[2]);
      final milliseconds = int.parse(timeParts[1]);

      return (hours * 3600) +
          (minutes * 60) +
          seconds +
          (milliseconds / 1000.0);
    } catch (e) {
      print('Error parsing time "$timeString": $e');
      return null;
    }
  }

  final startTimeSeconds = parseTimeToSeconds(startTimeStr);
  final endTimeSeconds = parseTimeToSeconds(endTimeStr);

  if (startTimeSeconds == null || endTimeSeconds == null) {
    return [];
  }

  return [startTimeSeconds, endTimeSeconds];
}

List<(String, double, double)> joinDuplicates(
    List<(String, double, double)> subtitleData) {
  final result = <(String, double, double)>[];
  for (final data in subtitleData) {
    final index = result.lastIndexWhere((e) => e.$1 == data.$1);
    if (index == -1 || result[index].$3 != data.$2) {
      result.add(data);
    } else {
      result[index] = (data.$1, result[index].$2, data.$3);
    }
  }
  return result;
}

Future<List<(String, double, double)>> readSrtTextLines(String rawLines) async {
  final lines = rawLines.split("\n");
  final List<(String, double, double)> textLines = [];

  String currentLine = "";
  List<double> currentTimes = [];
  bool isTextLine = false;

  for (final line in lines) {
    final trimmedLine = line.trim();

    if (trimmedLine.isEmpty) {
      // An empty line signifies the end of a subtitle block.
      // Reset the flag, as the next non-empty line will be an index.
      if (isTextLine && currentTimes.isNotEmpty) {
        textLines.add((currentLine, currentTimes[0], currentTimes[1]));
      }
      currentLine = "";
      currentTimes = [];
      isTextLine = false;
    } else if (int.tryParse(trimmedLine) != null) {
      // If the line can be parsed as an integer, it's an index number.
      // The next non-empty line should be the timecode, followed by text.
      isTextLine = false;
    } else if (trimmedLine.contains('-->')) {
      // If the line contains '-->', it's a timecode line.
      // The very next non-empty line(s) will be the subtitle text.
      currentTimes = parseSubtitleTimeRange(trimmedLine);
      isTextLine = true;
    } else if (isTextLine) {
      // If the flag is true, and it's not an empty line, index, or timecode,
      // then it must be a subtitle text line.
      currentLine += "\n$trimmedLine";
      currentLine = currentLine.trim();
    }
  }

  return joinDuplicates(textLines);
}
