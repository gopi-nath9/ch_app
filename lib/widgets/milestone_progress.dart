import 'package:flutter/material.dart';

class MilestoneProgress extends StatelessWidget {
  final String  icon;
  final String title;
  final String description;

  const MilestoneProgress({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 0, vertical: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: LinearGradient(
          colors: [
            Colors.yellow.withValues(alpha: 0.1),
            Colors.orange.withValues(alpha: 0.1),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(
          color: Colors.yellow.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
            Text(
            icon,
            style: TextStyle(fontSize: 48),
          ),
          // ShaderMask(
          //   shaderCallback: (bounds) => LinearGradient(
          //     colors: [
          //         Color(0xFFFCD34D), // amber-300
          //         Color(0xFFFDA4AF), // orange/pink feel
          //       ],
          //     begin: Alignment.topLeft,
          //     end: Alignment.bottomRight,
          //   ).createShader(bounds),
          //   child: Icon(
          //     icon,
          //     size: 48,
          //     color: Colors.white,
          //   ),
          // ),
          const SizedBox(height: 8),
          ShaderMask(
            shaderCallback: (bounds) => LinearGradient(
              colors: [
                Color(0xFFFCD34D), // amber-300
                Color(0xFFFDA4AF), // orange/pink feel
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ).createShader(bounds),
            child: Text(
              title,
              textAlign: TextAlign.center,
              style:  TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            description,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.orange[300],
            ),
          ),
        ],
      ),
    );
  }
}