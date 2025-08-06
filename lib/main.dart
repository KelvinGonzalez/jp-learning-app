import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:jp_learning_app/pages/home.dart';
import 'package:jp_learning_app/utils/database.dart';
import 'package:jp_learning_app/utils/gemini_help_manager.dart';
import 'package:jp_learning_app/utils/server_connection_manager.dart';
import 'package:jp_learning_app/utils/settings.dart';
import 'package:jp_learning_app/utils/subtitle_processing_manager.dart';
import 'package:jp_learning_app/widgets/video_controls.dart';
import 'package:provider/provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  final db = Database();

  runApp(
    MultiProvider(
      providers: [
        Provider<Database>(
          create: (_) => db,
          dispose: (context, db) => db.close(),
        ),
        ChangeNotifierProvider<SubtitleProcessingManager>(
          create: (_) => SubtitleProcessingManager(db),
        ),
        ChangeNotifierProvider<Settings>(
          create: (_) => Settings((settings) =>
              db.activateDailyFlashCards(settings.dailyFlashCardMinimum)),
          lazy: false,
        ),
        ChangeNotifierProvider<GeminiHelpManager>(
            create: (_) => GeminiHelpManager()),
        ChangeNotifierProvider<ServerConnectionManager>(
            create: (_) => ServerConnectionManager()),
        Provider<FlutterTts>(
            create: (_) => FlutterTts()
              ..setLanguage("ja-JP")
              ..setSpeechRate(0.5)),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
          colorScheme: const ColorScheme.dark(),
          useMaterial3: true,
        ),
        debugShowCheckedModeBanner: false,
        builder: (context, child) => Scaffold(
              body: child,
              bottomNavigationBar: const VideoControls(),
            ),
        home: const HomePage());
  }
}
