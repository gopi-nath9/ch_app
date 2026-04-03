import 'package:ch_app/constants/colors.dart';
import 'package:flutter/material.dart';

class LegendItem extends StatelessWidget {
  final String label;
  final DayState state;

  const LegendItem({
    required this.label,
    required this.state,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        /// 🎨 COLOR BOX
        Container(
          width: 16,
          height: 16,
          decoration: DayCardStyles.getDecoration(state)?.copyWith(
            borderRadius: BorderRadius.circular(6),
          ),
        ),

        const SizedBox(width: 8),

        /// 📝 LABEL
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            color: AppColorsLight.lightIndigoColor,
          ),
        ),
      ],
    );
  }
}