import 'package:ch_app/constants/colors.dart';
import 'package:ch_app/utils/progress_helper.dart';
import 'package:flutter/material.dart';

class HeroStatsCard extends StatelessWidget {
  final int currentDay;
   const HeroStatsCard({super.key,required this.currentDay});
  @override
  Widget build(BuildContext context) {
    final stats = HabitProgress(currentDay: currentDay);

    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Color(0xFF2D264B), // Your deep purple
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          // 1. THE PROGRESS RING (LEFT)
          Stack(
            alignment: Alignment.center,
            children: [
              SizedBox(
                height: 80,
                width: 80,
                child: CircularProgressIndicator(
                  value: stats.progressPercent,
                  strokeWidth: 6,
                  backgroundColor: Colors.white10,
                  valueColor: AlwaysStoppedAnimation<Color>(Color(0xFFFF5F5F)), // Reddish-pink
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ShaderMask(
                    shaderCallback: (bounds) => textGradient.createShader(bounds),
                    child: Text("${stats.currentDay}", 
                      style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white)),
                  ),
                  Text("of 21", style: TextStyle(fontSize: 10, color: Colors.white54)),
                ],
              ),
            ],
          ),

          SizedBox(width: 24),

          // 2. THE STATS COLUMN (CENTER)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildStatRow(Icons.check_circle_outline, Colors.tealAccent, 
                  "${stats.completedDays}", stats.completedDays == 1 ? "Day Completed" : "Days Completed"),
                SizedBox(height: 12),
                _buildStatRow(Icons.hourglass_top_rounded, Colors.white24, 
                  "${stats.daysRemaining}", stats.daysRemaining == 1 ? "Day To Go" : "Days To Go"),
              ],
            ),
          ),

          // 3. THE PREMIUM DIVIDER & ACTION (RIGHT)
          Container(
            height: 40,
            width: 1,
            color: Colors.white10,
          ),
          
          IconButton(
            icon: Icon(Icons.share_outlined, color: Colors.white70, size: 22),
            onPressed: () { /* Add Share Logic */ },
          ),
        ],
      ),
    );
  }

  // Helper to keep the UI clean and aligned
  Widget _buildStatRow(IconData icon, Color iconColor, String value, String label) {
    return Row(
      children: [
        Icon(icon, color: iconColor, size: 20),
        SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(value, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
            Text(label, style: TextStyle(fontSize: 11, color: Colors.white38)),
          ],
        )
      ],
    );
  }
}