import 'package:flutter/material.dart';
import 'package:jp_learning_app/utils/settings.dart';
import 'package:jp_learning_app/utils/subtitle_processing_manager.dart';
import 'package:jp_learning_app/widgets/messenger.dart';
import 'package:provider/provider.dart';
import 'package:file_picker/file_picker.dart';
import 'package:jp_learning_app/utils/database.dart';
import 'package:jp_learning_app/pages/lines.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SubtitlesPage extends StatefulWidget {
  const SubtitlesPage({super.key});

  @override
  State<SubtitlesPage> createState() => _SubtitlesPageState();
}

class _SubtitlesPageState extends State<SubtitlesPage> {
  final _searchController = TextEditingController();
  late Stream<List<Subtitle>> _subtitles;

  Future<void> _pickSrtFileAndAddSubtitles() async {
    final manager =
        Provider.of<SubtitleProcessingManager>(context, listen: false);
    final settings = Provider.of<Settings>(context, listen: false);

    const key = "agreedTOS";
    final prefs = await SharedPreferences.getInstance();
    final agreed = prefs.getBool(key) ?? false;

    if (!agreed) {
      final answer = await showDialog(
          context: context,
          builder: (context) {
            bool agreed = false;
            return StatefulBuilder(builder: (context, newSetState) {
              return AlertDialog(
                title: const Text("Disclaimer: Copyright and Content Usage"),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                        "You are responsible for ensuring you have the legal right to upload and use this subtitle file. Our app and the Gemini API are provided as a tool and do not grant any rights to the content. The entire translation process and data storage occur locally on your device. We are not liable for any copyright infringement or other legal issues that may result from your use of this tool."),
                    const SizedBox(height: 16.0),
                    Row(
                      children: [
                        Checkbox(
                            value: agreed,
                            onChanged: (value) =>
                                newSetState(() => agreed = value ?? false)),
                        const Expanded(
                            child: Text(
                                "I have read and agree to the copyright notice.")),
                      ],
                    )
                  ],
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Cancel"),
                  ),
                  TextButton(
                      onPressed: () => Navigator.pop(context, agreed),
                      child: const Text("Submit"))
                ],
              );
            });
          });

      if (answer == null) {
        manager.updateStatus('Disclaimer agreement was cancelled.');
        return;
      }
      prefs.setBool(key, answer);
      if (!answer) {
        manager.updateStatus('Disclaimer agreement was rejected.');
        return;
      }
    }

    if (manager.isProcessing) {
      sendAlert(context, "A file is already being processed.");
      return;
    }

    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['srt'],
        allowMultiple: false,
        withData: true,
      );

      if (result != null && result.files.isNotEmpty) {
        PlatformFile srtFile = result.files.first;
        manager.processSrtFile(srtFile, settings);
      } else {
        manager.updateStatus('File selection canceled.');
      }
    } catch (e) {
      manager.updateStatus('Error during file picking: $e');
      print('Error picking file: $e');
    }
  }

  List<Subtitle> _filter(List<Subtitle> subtitles) {
    final search = _searchController.text.toLowerCase().trim();
    if (search.isEmpty) return subtitles;
    return subtitles
        .where((s) => s.name.toLowerCase().trim().startsWith(search))
        .toList();
  }

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() => setState(() {}));
    _subtitles =
        Provider.of<Database>(context, listen: false).watchAllSubtitles();
  }

  @override
  Widget build(BuildContext context) {
    final manager = Provider.of<SubtitleProcessingManager>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Subtitles'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    manager.statusMessage,
                    style: TextStyle(
                        fontSize: 16,
                        color: Theme.of(context).textTheme.bodyLarge?.color),
                  ),
                ),
                if (manager.isProcessing)
                  const Padding(
                    padding: EdgeInsets.only(left: 8.0),
                    child: CircularProgressIndicator(strokeWidth: 2),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Search subtitles...',
                      prefixIcon: const Icon(Icons.search),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12.0),
                        borderSide: BorderSide.none,
                      ),
                      filled: true,
                      fillColor: Theme.of(context).cardColor,
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 10.0, horizontal: 16.0),
                    ),
                  ),
                ),
                IconButton(
                    onPressed: _searchController.clear,
                    icon: const Icon(Icons.close)),
              ],
            ),
          ),
          Expanded(
            child: StreamBuilder<List<Subtitle>>(
              stream: _subtitles,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(
                      child: Text('No subtitles file found. Add one!'));
                } else {
                  final subtitles = _filter(snapshot.data!);
                  return ListView.builder(
                    itemCount: subtitles.length,
                    itemBuilder: (context, index) {
                      final subtitle = subtitles[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        child: ListTile(
                          title: Text(subtitle.name),
                          trailing: const Icon(Icons.arrow_forward_ios),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    LinesPage(subtitles: subtitle),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  );
                }
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _pickSrtFileAndAddSubtitles,
        tooltip: 'Add New Subtitles',
        child: const Icon(Icons.add),
      ),
    );
  }
}
