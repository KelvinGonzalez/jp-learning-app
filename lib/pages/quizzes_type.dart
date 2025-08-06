import 'package:flutter/material.dart';
import 'package:jp_learning_app/pages/quizzes.dart';
import 'package:jp_learning_app/utils/database.dart';

class QuizzesTypePage extends StatelessWidget {
  const QuizzesTypePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> quizItems = [
      {
        'title': 'Word Quizzes',
        'icon': Icons.spellcheck,
        'color': Colors.teal.shade700,
        'type': QuizQuestionType.word,
      },
      {
        'title': 'Kanji Quizzes',
        'icon': Icons.draw,
        'color': Colors.indigo.shade700,
        'type': QuizQuestionType.kanji,
      },
      {
        'title': 'Grammar Quizzes',
        'icon': Icons.rule_folder,
        'color': Colors.brown.shade700,
        'type': QuizQuestionType.grammar,
      },
    ];

    const double itemVerticalSpacing = 12.0;
    const double screenPadding = 12.0;

    final int numItems = quizItems.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Quizzes'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final double availableHeight =
                constraints.maxHeight - (screenPadding * 2);
            final double availableWidth =
                constraints.maxWidth - (screenPadding * 2);

            // Item width will be the full available width (minus horizontal padding)
            final double itemWidth = availableWidth;

            // Minimum height for each block is half its width
            const double minItemHeight = 0.5; // Ratio: height / width
            final double calculatedMinHeight = itemWidth * minItemHeight;

            // Calculate the total height the content would take if each item was at its minimum height
            final double totalContentHeightAtMinHeight =
                (calculatedMinHeight * numItems) +
                    (itemVerticalSpacing * (numItems - 1));

            double finalItemHeight;
            ScrollPhysics scrollPhysics;

            if (availableHeight >= totalContentHeightAtMinHeight) {
              // If there's enough or more vertical space than needed for MIN height,
              // stretch vertically to fill available space.
              finalItemHeight =
                  (availableHeight - (itemVerticalSpacing * (numItems - 1))) /
                      numItems;

              // Ensure the stretched height doesn't go below the minimum required height
              if (finalItemHeight < calculatedMinHeight) {
                finalItemHeight = calculatedMinHeight;
              }
              scrollPhysics =
                  const NeverScrollableScrollPhysics(); // Disable scrolling
            } else {
              // If content would overflow even at min aspect ratio,
              // stick to min height and enable scrolling
              finalItemHeight = calculatedMinHeight;
              scrollPhysics =
                  const AlwaysScrollableScrollPhysics(); // Enable scrolling
            }

            return Padding(
              padding: const EdgeInsets.all(screenPadding),
              child: ListView.builder(
                itemCount: numItems,
                physics: scrollPhysics, // Apply the calculated physics
                itemBuilder: (context, index) {
                  final item = quizItems[index];
                  return Padding(
                    padding: EdgeInsets.only(
                        bottom:
                            index == numItems - 1 ? 0 : itemVerticalSpacing),
                    child: _buildQuizButton(
                      context,
                      item['title'] as String,
                      item['icon'] as IconData,
                      item['color'] as Color,
                      item['type'] as QuizQuestionType,
                      finalItemHeight, // Pass the calculated height
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }

  // Reusing and adapting the _buildGridButton for vertical list
  Widget _buildQuizButton(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    QuizQuestionType type,
    double height, // Accept the calculated height
  ) {
    return SizedBox(
      // Use SizedBox to enforce the calculated height
      height: height,
      child: Card(
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20.0),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () {
            Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (context) => QuizzesPage(type: type)));
          },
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
                  size: 70, // Keep icon size consistent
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
      ),
    );
  }
}
