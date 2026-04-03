
import 'package:flutter/material.dart';

class Habit21Grid extends StatelessWidget {
  final int completedDays; // how many days user completed

  const Habit21Grid({super.key, required this.completedDays});

  @override
  Widget build(BuildContext context) {
    final totalBoxes = 22; // 1 empty + 21 days

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: totalBoxes,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 7, // like GitHub week layout
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 1,
        ),
        itemBuilder: (context, index) {
          if (index == 0) {
            return const SizedBox();
          }

          final day = index; // Day 1 starts here
          final isCompleted = day <= completedDays;

          return Container(
            decoration: BoxDecoration(
              color: isCompleted
                  ? Colors.teal.withValues(alpha: 0.85) // light green
                  : Colors.grey.withValues(alpha: 0.3), // light grey
              borderRadius: BorderRadius.circular(4),
            ),
            child: Center(
              child: Text(
                "",
               
              ),
            ),
          );
        },
      ),
    );
  }
}