import 'package:flutter/material.dart';
import 'package:jp_learning_app/pages/line_detail.dart';
import 'package:jp_learning_app/utils/server_connection_manager.dart';
import 'package:jp_learning_app/utils/settings.dart';
import 'package:jp_learning_app/widgets/confirmation_dialogue.dart';
import 'package:provider/provider.dart';
import 'package:jp_learning_app/utils/database.dart';
import 'package:scrollable_positioned_list/scrollable_positioned_list.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

class LinesPage extends StatefulWidget {
  final Subtitle subtitles;

  const LinesPage({super.key, required this.subtitles});

  @override
  State<LinesPage> createState() => _LinesPageState();
}

class _LinesPageState extends State<LinesPage> {
  final ItemScrollController _itemScrollController = ItemScrollController();
  final ItemPositionsListener _itemPositionsListener =
      ItemPositionsListener.create();

  late Stream<List<Line>> _lineStream;

  List<Line> _currentLines = [];

  void _scrollToActiveSubtitle() {
    if (!mounted || _currentLines.isEmpty) return;

    final connectionManager =
        Provider.of<ServerConnectionManager>(context, listen: false);
    final currentTime = connectionManager.currentTimeWithOffset;

    if (currentTime == null) return;

    final int activeIndex = _currentLines
        .lastIndexWhere((line) => currentTime >= line.subtitleStartTime);

    if (activeIndex != -1 && _itemScrollController.isAttached) {
      _itemScrollController.scrollTo(
        index: activeIndex,
        duration: const Duration(milliseconds: 100),
        curve: Curves.easeInOut,
        alignment: 0.2,
      );
    }
  }

  @override
  void initState() {
    super.initState();
    final db = Provider.of<Database>(context, listen: false);
    final connectionManager =
        Provider.of<ServerConnectionManager>(context, listen: false);
    _lineStream = db.watchLinesForSubtitles(widget.subtitles.id)
      ..listen((lines) {
        _currentLines = lines;
        connectionManager.setCurrentLines(lines);
        WidgetsBinding.instance.addPostFrameCallback((_) {
          _scrollToActiveSubtitle();
        });
      });
    connectionManager.setOnSubtitleClicked((line) {
      print("Page type: ${context.widget.runtimeType}");
      if (context.widget.runtimeType == LineDetailPage) return;
      Navigator.push(context,
          MaterialPageRoute(builder: (context) => LineDetailPage(line: line)));
    });
    WakelockPlus.enable();
  }

  Widget _labelWidget(Widget widget, String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [Text(label), widget],
    );
  }

  @override
  Widget build(BuildContext context) {
    final settings = Provider.of<Settings>(context);
    final connectionManager = Provider.of<ServerConnectionManager>(context);

    return PopScope(
      onPopInvokedWithResult: (didPop, result) {
        Provider.of<ServerConnectionManager>(context, listen: false)
            .removeCurrentLines();
        WakelockPlus.disable();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.subtitles.name),
          backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          actions: [
            if (connectionManager.hasVideoData)
              IconButton(
                color: connectionManager.isTrackingSubtitles
                    ? Colors.white
                    : Colors.grey.shade700,
                icon: const Icon(Icons.my_location),
                onPressed: () => connectionManager.setIsTrackingSubtitles(
                    !connectionManager.isTrackingSubtitles),
              ),
            if (connectionManager.hasVideoData)
              IconButton(
                  onPressed: () {
                    showDialog(
                        context: context,
                        useRootNavigator: false,
                        builder: (context) {
                          final connectionManager =
                              Provider.of<ServerConnectionManager>(context);
                          const heightMin = 10.0;
                          const subPositionLimit = 0.0;
                          if (!connectionManager.hasVideoData) {
                            Navigator.pop(context);
                          }
                          return AlertDialog(
                            title: const Text("Subtitle Controls"),
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: connectionManager.hasVideoData
                                  ? [
                                      _labelWidget(
                                          Slider(
                                              min: -10,
                                              max: 10,
                                              divisions: 20,
                                              value: connectionManager
                                                  .subtitleTimeOffset!,
                                              onChanged: (value) =>
                                                  connectionManager
                                                      .setSubtitleTimeOffset(
                                                          value)),
                                          "Time Offset, Value: ${connectionManager.subtitleTimeOffset!.toStringAsFixed(0)}s"),
                                      const Divider(),
                                      _labelWidget(
                                          Slider(
                                              min: 0,
                                              max: 1,
                                              divisions: 10,
                                              value: connectionManager
                                                  .videoData!.backgroundOpacity,
                                              onChanged: (value) =>
                                                  connectionManager
                                                      .setBackgroundOpacity(
                                                          value)),
                                          "Opacity, Value: ${connectionManager.videoData!.backgroundOpacity.toStringAsFixed(1)}"),
                                      const Divider(),
                                      _labelWidget(
                                          Slider(
                                              min: heightMin,
                                              max: heightMin * 5,
                                              divisions: 4,
                                              value: connectionManager
                                                  .videoData!.backgroundHeight,
                                              onChanged: (value) =>
                                                  connectionManager
                                                      .setBackgroundHeight(
                                                          value)),
                                          "Background Height, Value: x${connectionManager.videoData!.backgroundHeight ~/ heightMin}"),
                                      const Divider(),
                                      _labelWidget(
                                          RangeSlider(
                                              min: subPositionLimit,
                                              max: 100 - subPositionLimit,
                                              divisions: 10,
                                              values: RangeValues(
                                                  connectionManager.videoData!
                                                      .topSubtitlePosition,
                                                  100 -
                                                      connectionManager
                                                          .videoData!
                                                          .bottomSubtitlePosition),
                                              onChanged: (range) =>
                                                  connectionManager
                                                    ..setTopSubtitlePosition(
                                                        range.start)
                                                    ..setBottomSubtitlePosition(
                                                        100 - range.end)),
                                          "Subtitle Positions, Values: ${(connectionManager.videoData!.topSubtitlePosition / 100).toStringAsFixed(1)} & ${(1 - (connectionManager.videoData!.bottomSubtitlePosition) / 100).toStringAsFixed(1)}"),
                                      const Divider(),
                                      _labelWidget(
                                          Slider(
                                              min: 0,
                                              max: SubtitleMode.values.length -
                                                  1,
                                              divisions: SubtitleMode
                                                      .values.length -
                                                  1,
                                              value: connectionManager
                                                  .subtitleMode.index
                                                  .toDouble(),
                                              onChanged: (value) =>
                                                  connectionManager
                                                      .setSubtitleMode(
                                                          SubtitleMode.values[
                                                              value.toInt()])),
                                          "Subtitle Mode, Value: ${connectionManager.subtitleMode.name}"),
                                    ]
                                  : [],
                            ),
                          );
                        });
                  },
                  icon: const Icon(Icons.tune)),
            IconButton(
                onPressed: () async {
                  final answer = await askConfirmation(
                      context,
                      "Delete Subtitles?",
                      "Deleting this list will only delete its lines, not the words or Kanji learnt from it.");
                  if (!answer || !context.mounted) return;
                  Navigator.pop(context);
                  final db = Provider.of<Database>(context, listen: false);
                  await db.deleteSubtitles(widget.subtitles.id);
                },
                icon: const Icon(Icons.delete))
          ],
        ),
        body: StreamBuilder<List<Line>>(
          stream: _lineStream,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(child: Text('Error: ${snapshot.error}'));
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(
                  child: Text('No lines found for these subtitles.'));
            } else {
              final lines = snapshot.data!;

              if (connectionManager.isTrackingSubtitles) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  _scrollToActiveSubtitle();
                });
              }

              return ScrollablePositionedList.builder(
                itemCount: lines.length,
                itemScrollController: _itemScrollController,
                itemPositionsListener: _itemPositionsListener,
                itemBuilder: (context, index) {
                  final line = lines[index];
                  return Card(
                    color: connectionManager.lineIsActiveSubtitle(line)
                        ? Colors.grey.shade700
                        : null,
                    margin:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    child: ListTile(
                      title: Text(line.string),
                      subtitle: settings.showTranslations
                          ? Text(line.translation)
                          : null,
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => LineDetailPage(line: line),
                          ),
                        );
                      },
                      onLongPress: () {
                        connectionManager
                            .sendSeekCommand(line.subtitleStartTime);
                      },
                    ),
                  );
                },
              );
            }
          },
        ),
      ),
    );
  }
}
