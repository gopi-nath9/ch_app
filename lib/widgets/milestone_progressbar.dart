import 'package:animate_do/animate_do.dart';
import 'package:ch_app/constants/colors.dart';
import 'package:ch_app/widgets/show_milestone_award.dart';
import 'package:flutter/material.dart';

class MilestoneProgressBar extends StatelessWidget {
  final int currentDay; // Pass 1 to 21
  final int totalDays = 21;

  const MilestoneProgressBar({super.key, required this.currentDay});

  @override
  Widget build(BuildContext context) {
    double progressPercentage = (currentDay - 1) / (totalDays - 1);

    return Container(
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          // 1. THE CONNECTION LINES (Track + Progress)
          Positioned(
            top: 24, // Half of the circle height (48/2)
            left: 30, // Offset to start from center of first icon
            right: 40, // Offset to end at center of last icon
            child: Stack(
              children: [
                // Background Track
                Container(
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                // Animated Progress Fill
                AnimatedContainer(
                  duration: const Duration(milliseconds: 800),
                  curve: Curves.easeInOut,
                  height: 4,
                  width: (MediaQuery.of(context).size.width - 80) * progressPercentage,
                  decoration: BoxDecoration(
                    gradient: btnGradient,
                    borderRadius: BorderRadius.circular(2),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.orange.withValues(alpha: 0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // 2. THE MILESTONE ICONS
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _buildMilestone(
                label: "Start",
                icon: Icons.flag_outlined,
                isActive: currentDay >= 1,
                onbefore: currentDay ==0,
                activeGradient: const [Color(0xFF34D399), Color(0xFF14B8A6)],
                onTap: () => showMilestoneAward(context, 1,isActive:currentDay >= 1),
              ),
              _buildMilestone(
                label: "Day 7",
                icon: Icons.workspace_premium_sharp,
                isActive: currentDay >= 7,
                onbefore: currentDay ==6,
                activeGradient: const [Color(0xFFFBBF24), Color(0xFFF97316)],
                onTap: () => showMilestoneAward(context, 7,isActive:currentDay >= 7),

              ),
              _buildMilestone(
                label: "Day 14",
                icon: Icons.local_fire_department_outlined,
                isActive: currentDay >= 14,
                onbefore: currentDay ==13,
                activeGradient: const [Color(0xFFFB923C), Color(0xFFEC4899)],
                onTap: () => showMilestoneAward(context, 14,isActive:currentDay >= 14),
              ),
              _buildMilestone(
                label: "Day 21",
                icon: Icons.emoji_events_outlined, // Trophy
                isActive: currentDay >= 21,
                onbefore: currentDay >=18,
                activeGradient: const [Color(0xFFF472B6), Color(0xFFA855F7)],
                onTap: () => showMilestoneAward(context, 21,isActive:currentDay >= 21),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMilestone({
    required String label,
    required IconData icon,
    required bool isActive,
    required bool onbefore,
    required List<Color> activeGradient,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 500),
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: isActive ? LinearGradient(colors: activeGradient) : null,
              color: isActive ? null : const Color(0xFF1E293B).withValues(alpha: 1),
              border: isActive ? null : Border.all(color: Colors.white10, width: 2),
              boxShadow: isActive
                  ? [
                      BoxShadow(
                        color: activeGradient.last.withValues(alpha: 0.4),
                        blurRadius: 12,
                        spreadRadius: 1,
                      )
                    ]
                  : [],
            ),
            child: Pulse(
              animate: onbefore,
              infinite: true,
              duration: Duration(seconds: 2),
              from: 1.0,
              to: 1.2,
              child: Icon(
                icon,
                color: isActive ? Colors.white : Colors.white24,
                size: 22,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            label,
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
              color: isActive ? Colors.white70 : Colors.white24,
            ),
          ),
        ],
      ),
    );
  }
}