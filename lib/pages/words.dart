import 'package:flutter/material.dart';
import 'package:jp_learning_app/utils/kana_to_romaji.dart';
import 'package:jp_learning_app/utils/settings.dart';
import 'package:provider/provider.dart';
import 'package:jp_learning_app/utils/database.dart';
import 'package:jp_learning_app/pages/word_detail.dart';

class WordsPage extends StatefulWidget {
  const WordsPage({super.key});

  @override
  State<WordsPage> createState() => _WordsPageState();
}

class _WordsPageState extends State<WordsPage> {
  final _searchController = TextEditingController();
  late Future<List<Word>> _allWords;

  List<Word> _filter(List<Word> words) {
    final search = _searchController.text.toLowerCase().trim();
    if (search.isEmpty) return words;
    return words
        .where((word) =>
            word.string.startsWith(search) ||
            word.hiragana.startsWith(search) ||
            KanaConverter.convertHiraganaToRomaji(word.hiragana)
                .startsWith(search) ||
            word.translation.toLowerCase().startsWith(search))
        .toList();
  }

  @override
  void initState() {
    super.initState();
    final db = Provider.of<Database>(context, listen: false);
    _allWords = db.getAllWords();
    _searchController.addListener(() => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    final settings = Provider.of<Settings>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('All Words'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Search words...',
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
            child: FutureBuilder<List<Word>>(
              future: _allWords,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text('No words found.'));
                } else {
                  final words = _filter(snapshot.data!);
                  return ListView.builder(
                    padding: const EdgeInsets.all(8.0),
                    itemCount: words.length,
                    itemBuilder: (context, index) {
                      final word = words[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                            vertical: 4, horizontal: 8),
                        child: ListTile(
                          title: Text(word.string),
                          subtitle: settings.showHiragana ||
                                  settings.showTranslations
                              ? Text(
                                  '${settings.showHiragana ? word.hiragana : ""}${settings.showHiragana && settings.showTranslations ? " - " : ""}${settings.showTranslations ? word.translation : ""}')
                              : null,
                          trailing: Text(word.type),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    WordDetailPage(word: word),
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
    );
  }
}
