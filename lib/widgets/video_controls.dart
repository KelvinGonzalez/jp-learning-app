import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:audio_video_progress_bar/audio_video_progress_bar.dart';
import 'package:jp_learning_app/utils/server_connection_manager.dart';

class VideoControls extends StatelessWidget {
  const VideoControls({super.key});

  @override
  Widget build(BuildContext context) {
    final connectionManager = Provider.of<ServerConnectionManager>(context);

    if (!connectionManager.hasConnection || !connectionManager.hasVideoData) {
      return const SizedBox.shrink();
    }

    return BottomAppBar(
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            IconButton(
                onPressed: () => connectionManager.goToNextVideo(),
                icon: const Icon(
                  Icons.skip_next,
                  size: 32,
                )),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0),
                child: ProgressBar(
                  progress: Duration(
                    milliseconds:
                        (connectionManager.currentTime! * 1000).toInt(),
                  ),
                  total: Duration(
                    milliseconds: (connectionManager.duration! * 1000).toInt(),
                  ),
                  onSeek: (duration) {
                    connectionManager
                        .sendSeekCommand(duration.inSeconds.toDouble());
                  },
                ),
              ),
            ),
            IconButton(
              onPressed: () => connectionManager.togglePlay(),
              icon: Icon(
                connectionManager.isPlaying ? Icons.pause : Icons.play_arrow,
                size: 32,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
