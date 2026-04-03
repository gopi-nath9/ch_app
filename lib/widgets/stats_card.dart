import 'package:ch_app/widgets/card_bg.dart';
import 'package:ch_app/widgets/card_title.dart';
import 'package:ch_app/widgets/stat_item.dart';
import 'package:flutter/material.dart';

class StatsCard extends StatelessWidget {
  final int currentDay;

  const StatsCard({
    super.key,
    required this.currentDay,
  });

  @override
  Widget build(BuildContext context) {
    final int streak = currentDay - 1; // days fully completed
    final int remaining = 21 - streak;
    final double progress = (streak / 21) * 100;

    return CardBG(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          /// 📈 HEADER
          CardTitle(title: "Your Stats", icon: Icons.trending_up),

          /// 📊 GRID
          GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.3,
            children: [

              /// ✅ DAYS COMPLETED
              StatItem(
                value: streak.toString(),
                label: "Days Completed",
                colors: const [
                  Color(0xFF6EE7B7), // emerald-300
                  Color(0xFF5EEAD4), // teal-300
                ],
                bgColors: const [
                  Color(0xFF10B981), // emerald-500
                  Color(0xFF14B8A6), // teal-500
                ],
              ),

              /// ⏳ DAYS REMAINING
              StatItem(
                value: remaining.toString(),
                label: "Days Remaining",
                colors: const [
                  Color(0xFFCBD5F5),
                  Color(0xFF94A3B8),
                ],
                bgColors: const [
                  Color(0xFF64748B),
                  Color(0xFF475569),
                ],
              ),

              /// 📊 COMPLETION %
              StatItem(
                value: "${progress.toStringAsFixed(0)}%",
                label: "Completion",
                colors: const [
                  Color(0xFFFCD34D), // amber-300
                  Color(0xFFFDA4AF), // orange/pink feel
                ],
                bgColors: const [
                  Color(0xFFF59E0B),
                  Color(0xFFF97316),
                ],
              ),

              /// 📅 CURRENT DAY
              StatItem(
                value: currentDay.toString(),
                label: "Current Day",
                colors: const [
                  Color(0xFFF9A8D4), // pink-300
                  Color(0xFFFDA4AF), // rose-300
                ],
                bgColors: const [
                  Color(0xFFEC4899),
                  Color(0xFFF43F5E),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}