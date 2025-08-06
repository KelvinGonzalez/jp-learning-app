import 'package:flutter/material.dart';
import 'package:jp_learning_app/utils/server_connection_manager.dart';
import 'package:provider/provider.dart';
import 'package:jp_learning_app/utils/settings.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  Widget _labelWidget(Widget widget, String label, dynamic value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: const TextStyle(fontSize: 16)),
                widget
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Text(value.toString(), style: const TextStyle(fontSize: 16)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final settings = Provider.of<Settings>(context);
    final connectionManager = Provider.of<ServerConnectionManager>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16.0),
              children: [
                SwitchListTile(
                  title: const Text('Show Translations'),
                  subtitle: const Text('Show English translations on lists.'),
                  value: settings.showTranslations,
                  onChanged: settings.toggleShowTranslations,
                ),
                const Divider(),
                SwitchListTile(
                  title: const Text('Show Hiragana'),
                  subtitle: const Text('Show Hiragana readings for words.'),
                  value: settings.showHiragana,
                  onChanged: settings.toggleShowHiragana,
                ),
                const Divider(),
                SwitchListTile(
                  title: const Text('Show Romaji'),
                  subtitle: const Text('Show Romaji readings for words.'),
                  value: settings.showRomaji,
                  onChanged:
                      settings.showHiragana ? settings.toggleShowRomaji : null,
                ),
                const Divider(),
                SwitchListTile(
                  title: const Text('Show Simple Flash Cards'),
                  subtitle: const Text('Show less gradings for flash cards.'),
                  value: settings.showSimpleFlashCards,
                  onChanged: settings.toggleShowSimpleFlashCards,
                ),
                const Divider(),
                _labelWidget(
                    Slider(
                      min: 10,
                      max: 50,
                      divisions: 4,
                      value: settings.dailyFlashCardMinimum.toDouble(),
                      onChanged: (value) =>
                          settings.setDailyFlashCardMinimum(value.toInt()),
                    ),
                    'Flash Cards Daily Minimum',
                    settings.dailyFlashCardMinimum),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              "This application uses the Gemini API from Google for its generative AI features.",
              style: TextStyle(
                fontStyle: FontStyle.italic,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextButton(
                  onPressed: () {
                    showDialog(
                        context: context,
                        builder: (context) => AlertDialog(
                              title: const Text("Viewing IP Address"),
                              content: Text(
                                  "Your address is: ${connectionManager.serverIp}"),
                              actions: [
                                TextButton(
                                    onPressed: () => Navigator.pop(context),
                                    child: const Text("Close"))
                              ],
                            ));
                  },
                  child: Text(
                      connectionManager.hasConnection
                          ? "Connected to Extension"
                          : "View IP Address",
                      textAlign: TextAlign.center),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextButton(
                    onPressed: () {
                      final controller =
                          TextEditingController(text: settings.geminiKey);
                      showDialog(
                          context: context,
                          builder: (context) => AlertDialog(
                                title: const Text("Gemini API Key"),
                                content: TextField(
                                  controller: controller,
                                  decoration: const InputDecoration(
                                      hintText: "Enter key..."),
                                ),
                                actions: [
                                  TextButton(
                                      onPressed: () => Navigator.pop(context),
                                      child: const Text("Cancel")),
                                  TextButton(
                                      onPressed: () {
                                        settings.setGeminiKey(
                                            controller.text.trim());
                                        Navigator.pop(context);
                                      },
                                      child: const Text("Save"))
                                ],
                              ));
                    },
                    child: const Text("Gemini API Key")),
              )
            ],
          )
        ],
      ),
    );
  }
}
