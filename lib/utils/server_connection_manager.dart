import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:jp_learning_app/utils/database.dart';
import 'package:network_info_plus/network_info_plus.dart';
import 'package:socket_io/socket_io.dart';

class VideoData {
  final bool isPlaying;
  final double currentTime;
  final double duration;
  final double topSubtitlePosition;
  final double bottomSubtitlePosition;
  final double backgroundOpacity;
  final double backgroundHeight;
  final double subtitleTimeOffset;

  const VideoData(
      {required this.isPlaying,
      required this.currentTime,
      required this.duration,
      required this.topSubtitlePosition,
      required this.bottomSubtitlePosition,
      required this.backgroundOpacity,
      required this.backgroundHeight,
      required this.subtitleTimeOffset});

  @override
  String toString() {
    return "isPlaying: $isPlaying, currentTime: $currentTime, duration: $duration";
  }
}

enum SubtitleMode {
  kanji(name: "Kanji", convert: _kanjiConvert),
  hiragana(name: "Hiragana", convert: _hiraganaConvert),
  english(name: "English", convert: _englishConvert),
  none(name: "None", convert: _noneConvert);

  static String _kanjiConvert(Line line) => line.string;
  static String _hiraganaConvert(Line line) => line.hiragana;
  static String _englishConvert(Line line) => line.translation;
  static String _noneConvert(Line line) => "";

  final String name;
  final String Function(Line) convert;

  const SubtitleMode({required this.name, required this.convert});
}

class ServerConnectionManager extends ChangeNotifier {
  Server? _ioServer;
  String _serverIp = 'Not available';
  static const int _port = 3000;
  Socket? _connection;
  VideoData? _videoData;
  List<Line>? _currentLines;
  void Function(Line)? _onSubtitleClicked;
  SubtitleMode _subtitleMode = SubtitleMode.kanji;
  bool _isTrackingSubtitles = false;

  String get serverIp => _serverIp;
  bool get hasConnection => _connection != null;
  bool get hasVideoData => _videoData != null;
  bool get isPlaying => _videoData?.isPlaying ?? false;
  double? get currentTime => _videoData?.currentTime;
  double? get currentTimeWithOffset => _videoData != null
      ? _videoData!.currentTime + _videoData!.subtitleTimeOffset
      : null;
  double? get duration => _videoData?.duration;
  VideoData? get videoData => _videoData;
  double? get subtitleTimeOffset => _videoData?.subtitleTimeOffset;
  SubtitleMode get subtitleMode => _subtitleMode;
  bool get isTrackingSubtitles => _isTrackingSubtitles;

  ServerConnectionManager() {
    _initServer();
  }

  Future<void> _initServer() async {
    _ioServer = Server();
    final info = NetworkInfo();
    String? wifiIP = await info.getWifiIP();
    if (wifiIP != null) {
      _serverIp = wifiIP;
      notifyListeners();

      _ioServer?.on('connection', (client) {
        if (_connection != null) {
          print("Connection already established.");
          return;
        }
        print("Client connected!");
        _connection = client;
        notifyListeners();

        _connection?.on('message', (data) {
          print("Message from extension: $data");
          try {
            final Map<String, dynamic> message = json.decode(data);
            final String event = message['event'] ?? '';

            if (event == 'video_state_update') {
              _videoData = VideoData(
                isPlaying: message['isPlaying'] ?? isPlaying,
                currentTime: (message['currentTime'] ?? 0.0).toDouble(),
                duration: (message['duration'] ?? 0.0).toDouble(),
                topSubtitlePosition:
                    (message['topPositionPercent'] ?? 0.0).toDouble(),
                bottomSubtitlePosition:
                    (message['bottomPositionPercent'] ?? 0.0).toDouble(),
                backgroundOpacity:
                    (message['backgroundOpacity'] ?? 0.0).toDouble(),
                backgroundHeight:
                    (message['backgroundPaddingV'] ?? 0.0).toDouble(),
                subtitleTimeOffset: (message['timeOffset'] ?? 0.0).toDouble(),
              );
              print("Video State Update: $_videoData");
              if (_currentLines != null) {
                updateSubtitles();
              }
            } else if (event == "video_absent") {
              _videoData = null;
              print("There is no active video on the current tab.");
              clearAllSubtitles();
            } else if (event == "subtitle_clicked") {
              final String channel = message['channel'];
              onSubtitleClicked(channel);
            }
          } catch (e) {
            print("Error parsing message from extension: $e, Data: $data");
          }
          notifyListeners();
        });

        _connection?.on('disconnect', (reason) {
          if (!hasConnection) return;
          _connection = null;
          _videoData = null;
          print("Device disconnected: $reason");
          notifyListeners();
        });

        _connection?.emit("message", "Flutter server connected to extension!");
      });

      _ioServer?.listen(_port);
    }
  }

  void setOnSubtitleClicked(void Function(Line) callback) {
    _onSubtitleClicked = callback;
  }

  void onSubtitleClicked(String channel) {
    if (_onSubtitleClicked == null) return;
    final subtitles = getVisibleSubtitles();
    final index = channel == "top" ? 1 : (channel == "bottom" ? 0 : null);
    if (index == null) return;
    _onSubtitleClicked!(subtitles[index]);
  }

  void setCurrentLines(List<Line> lines) {
    _currentLines = lines;
    updateSubtitles();
  }

  void removeCurrentLines() {
    _currentLines = null;
    clearAllSubtitles();
  }

  List<Line> getVisibleSubtitles() {
    if (!hasConnection || _currentLines == null || !hasVideoData) return [];
    final subtitles = <Line>[];
    for (final line in _currentLines!) {
      if (currentTimeWithOffset! >= line.subtitleStartTime &&
          currentTimeWithOffset! < line.subtitleEndTime) {
        subtitles.add(line);
      }
    }
    return subtitles;
  }

  void updateSubtitles() {
    final subtitles = getVisibleSubtitles();
    if (subtitles.isEmpty) {
      clearAllSubtitles();
    } else {
      setBottomSubtitle(_subtitleMode.convert(subtitles[0]));
      if (subtitles.length > 1) {
        setTopSubtitle(_subtitleMode.convert(subtitles[1]));
      } else {
        clearTopSubtitle();
      }
    }
  }

  bool lineIsActiveSubtitle(Line line) {
    return getVisibleSubtitles().contains(line);
  }

  void _sendMessage(String type, Map<String, dynamic> payload) {
    if (!hasConnection) {
      print("Cannot send message, no connection.");
      return;
    }
    final message = json.encode({
      "type": type,
      "payload": payload,
    });
    _connection?.emit("message", message);
    print("Sent message: $message");
  }

  void sendPlayCommand() {
    _sendMessage("control", {"command": "play"});
  }

  void sendPauseCommand() {
    _sendMessage("control", {"command": "pause"});
  }

  void togglePlay() {
    if (!hasVideoData) return;
    isPlaying ? sendPauseCommand() : sendPlayCommand();
  }

  void sendSeekCommand(double timeInSeconds) {
    _sendMessage("control", {"command": "seek", "time": timeInSeconds});
  }

  void setTopSubtitle(String text) {
    _sendMessage("subtitle", {"channel": "top", "text": text});
  }

  void setBottomSubtitle(String text) {
    _sendMessage("subtitle", {"channel": "bottom", "text": text});
  }

  void clearTopSubtitle() {
    _sendMessage("clear_subtitle", {"channel": "top"});
  }

  void clearBottomSubtitle() {
    _sendMessage("clear_subtitle", {"channel": "bottom"});
  }

  void clearAllSubtitles() {
    clearTopSubtitle();
    clearBottomSubtitle();
  }

  void setSubtitlePosition(String channel, double positionPercent) {
    assert(channel == 'top' || channel == 'bottom',
        "Channel must be 'top' or 'bottom'");
    final setting = (channel == 'top') ? 'topHeight' : 'bottomHeight';
    _sendMessage("style", {"setting": setting, "value": positionPercent});
  }

  void setTopSubtitlePosition(double positionPercent) =>
      setSubtitlePosition("top", positionPercent);

  void setBottomSubtitlePosition(double positionPercent) =>
      setSubtitlePosition("bottom", positionPercent);

  void setBackgroundOpacity(double opacity) {
    _sendMessage("style",
        {"setting": "backgroundOpacity", "value": opacity.clamp(0.0, 1.0)});
  }

  void setBackgroundHeight(double verticalPadding) {
    _sendMessage(
        "style", {"setting": "backgroundHeight", "value": verticalPadding});
  }

  void setSubtitleTimeOffset(double timeInSeconds) {
    _sendMessage("set_time_offset", {"value": timeInSeconds});
  }

  void setSubtitleMode(SubtitleMode mode) {
    _subtitleMode = mode;
    notifyListeners();
  }

  void goToNextVideo() {
    _sendMessage("control", {"command": "next"});
  }

  void setIsTrackingSubtitles(bool value) {
    _isTrackingSubtitles = value;
    notifyListeners();
  }
}
