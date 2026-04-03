import 'package:ch_app/constants/colors.dart';
import 'package:flutter/material.dart';

class StatItem extends StatelessWidget {
  final String value;
  final String label;
  final List<Color> colors;     // text gradient
  final List<Color> bgColors;   // background gradient

  const StatItem({
    super.key,
    required this.value,
    required this.label,
    required this.colors,
    required this.bgColors,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: bgColors.map((c) => c.withOpacity(0.1)).toList(),
        ),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: bgColors.first.withOpacity(0.2),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          /// 🌈 VALUE
          ShaderMask(
            shaderCallback: (bounds) => LinearGradient(
              colors: colors,
            ).createShader(bounds),
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),

          const SizedBox(height: 4),

          /// 📝 LABEL
          Text(
            label,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12,
              color: AppColorsLight.lightIndigoColor, // slate-400
            ),
          ),
        ],
      ),
    );
  }
}