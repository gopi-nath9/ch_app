import 'dart:ui';
import 'package:flutter/material.dart';

class MilestoneBottomSheet extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;
  final Color? backgroundColor;
  final List<Color>? gradientColors;
  final VoidCallback? onActionPressed;
  final String actionLabel;

  const MilestoneBottomSheet({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    this.backgroundColor,
    this.gradientColors,
    this.onActionPressed,
    this.actionLabel = "Continue",
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      // High-end rounded top corners
      decoration: BoxDecoration(
        color: backgroundColor ?? const Color(0xFF1E1B33),
        gradient: gradientColors != null 
          ? LinearGradient(colors: gradientColors!, begin: Alignment.topLeft, end: Alignment.bottomRight)
          : null,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      child: Column(
        mainAxisSize: MainAxisSize.min, // Sheet fits content height
        children: [
          // 1. THE DRAG HANDLE (UX Signal)
          Container(
            height: 4,
            width: 40,
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          const SizedBox(height: 30),

          // 2. THE ICON (With a subtle glow)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: 0.1),
            ),
            child: Icon(icon, size: 40, color: Colors.white),
          ),
          const SizedBox(height: 24),

          // 3. TITLE & DESCRIPTION
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 12),
          Text(
            description,
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: Colors.white.withValues(alpha: 0.7), height: 1.5),
          ),
          const SizedBox(height: 32),

          // 4. THE ACTION BUTTON
          SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton(
              onPressed: onActionPressed ?? () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white.withValues(alpha: 0.15),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: Text(actionLabel, style: const TextStyle(fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(height: 16), // Bottom safe area
        ],
      ),
    );
  }
}