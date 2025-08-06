import 'package:flutter/material.dart';
import 'package:jp_learning_app/pages/call.dart';
import 'package:jp_learning_app/pages/flash_cards.dart';
import 'package:jp_learning_app/pages/subtitles.dart';
import 'package:jp_learning_app/pages/grammar_rules.dart';
import 'package:jp_learning_app/pages/kanji.dart';
import 'package:jp_learning_app/pages/quizzes_type.dart';
import 'package:jp_learning_app/pages/settings.dart';
import 'package:jp_learning_app/pages/words.dart';
import 'package:jp_learning_app/utils/subtitle_processing_manager.dart';
import 'package:jp_learning_app/widgets/messenger.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final subtitleManager = Provider.of<SubtitleProcessingManager>(context);
    final List<Map<String, dynamic>> menuItems = [
      {
        'title': 'Subtitles',
        'icon': Icons.subtitles,
        'color': Colors.blue.shade700,
        'onTap': () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const SubtitlesPage()),
          );
        },
      },
      {
        'title': 'Words',
        'icon': Icons.text_fields,
        'color': Colors.green.shade700,
        'onTap': () {
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => const WordsPage()));
        },
      },
      {
        'title': 'Kanji',
        'icon': Icons.brush,
        'color': Colors.orange.shade700,
        'onTap': () {
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => const KanjiPage()));
        },
      },
      {
        'title': 'Grammar',
        'icon': Icons.rule,
        'color': Colors.purple.shade700,
        'onTap': () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const GrammarRulesPage()),
          );
        }
      },
      {
        'title': 'Quizzes',
        'icon': Icons.quiz,
        'color': Colors.red.shade700,
        'onTap': () {
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => const QuizzesTypePage()));
        }
      },
      {
        'title': 'Flash Cards',
        'icon': Icons.style,
        'color': Colors.cyan.shade700,
        'onTap': () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const FlashCardsPage()),
          );
        }
      },
      {
        'title': 'Call',
        'icon': Icons.call,
        'color': Colors.lightGreen.shade700,
        'onTap': () {
          if (subtitleManager.isProcessing) {
            sendAlert(
                context, "Cannot call when subtitles are being processed.");
            return;
          }
          Navigator.push(context,
              MaterialPageRoute(builder: (context) => const CallPage()));
        }
      },
      {
        'title': 'Options',
        'icon': Icons.settings,
        'color': Colors.yellow.shade700,
        'onTap': () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const SettingsPage()),
          );
        }
      },
    ];

    const int crossAxisCount = 2;
    const double crossAxisSpacing = 12.0;
    const double mainAxisSpacing = 12.0;
    const double gridPadding = 12.0;

    final int numItems = menuItems.length;
    final int numRows = (numItems / crossAxisCount).ceil();

    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final double availableHeight =
                constraints.maxHeight - (gridPadding * 2);
            final double availableWidth =
                constraints.maxWidth - (gridPadding * 2);

            final double itemWidth =
                (availableWidth - (crossAxisSpacing * (crossAxisCount - 1))) /
                    crossAxisCount;

            final double idealTotalHeightForSquares =
                (itemWidth * numRows) + (mainAxisSpacing * (numRows - 1));

            double childAspectRatio = 1.0;
            ScrollPhysics scrollPhysics;

            if (availableHeight > idealTotalHeightForSquares) {
              final double stretchedItemHeight =
                  (availableHeight - (mainAxisSpacing * (numRows - 1))) /
                      numRows;
              childAspectRatio = itemWidth / stretchedItemHeight;
              scrollPhysics = const NeverScrollableScrollPhysics();
            } else {
              childAspectRatio = 1.0;
              scrollPhysics = const AlwaysScrollableScrollPhysics();
            }

            return Padding(
              padding: const EdgeInsets.all(gridPadding),
              child: GridView.builder(
                itemCount: numItems,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: crossAxisSpacing,
                  mainAxisSpacing: mainAxisSpacing,
                  childAspectRatio: childAspectRatio,
                ),
                physics: scrollPhysics,
                itemBuilder: (context, index) {
                  final item = menuItems[index];
                  return _buildGridButton(
                    context,
                    item['title'] as String,
                    item['icon'] as IconData,
                    item['color'] as Color,
                    item['onTap'] as VoidCallback,
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildGridButton(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    VoidCallback onTap,
  ) {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.0),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        splashColor: color.withOpacity(0.4),
        highlightColor: color.withOpacity(0.2),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [color.withOpacity(0.9), color],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 70,
                color: Colors.white,
              ),
              const SizedBox(height: 15),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  shadows: [
                    Shadow(
                      offset: Offset(2.0, 2.0),
                      blurRadius: 5.0,
                      color: Color.fromARGB(150, 0, 0, 0),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
