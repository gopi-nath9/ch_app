import 'package:ch_app/widgets/milestone_bottomsheet.dart';
import 'package:flutter/material.dart';

void showMilestoneAward(BuildContext context, int day, {bool isActive = true}) {
  // Define data based on the milestone
  IconData icon;
  String title;
  String desc;
  String label;
  List<Color> gradient;

  if (day == 7) {
    icon = Icons.workspace_premium;
    title = "7-Day Bronze Medal!";
    desc = isActive?"First week down! You've officially proven you have the discipline to change.":"One week of consistency. You've taken the first big step towards building a new habit.";
     gradient = [const Color(0xFFCD7F32), const Color(0xFF8B4513)]; // Bronze  
     label = "Keep it up!";
  } else if (day == 14) {
    icon = Icons.local_fire_department;
    title = "14-Day Silver Streak!";
    desc = isActive?"Two weeks of consistency. This habit is now becoming part of who you are.":"You're well on your way to making this a permanent part of your routine.";

    gradient = [const Color(0xFFC0C0C0), const Color(0xFF708090)]; // Silver
    label="You're doing great!";
  } else if (day == 21) {
    icon = Icons.emoji_events;
    title = "21-Day Gold Mastery!";
    desc = isActive?"Mission Accomplished. You've completed the challenge and built a lasting habit.":"You've achieved a significant milestone in your journey towards a better you.";
    gradient = [const Color(0xFFFFD700), const Color(0xFFB8860B)]; // Gold
    label = "Congratulations!";

  } else if (day == 1) {
    icon = Icons.celebration;
    title = "The Journey Begins!";
    desc = isActive?"Congratulations on taking the first step towards building a new habit!":"Every great journey starts with a single step. You're off to a great start.";
    gradient = [const Color(0xFF34D399), const Color(0xFF14B8A6)]; // Green
    label = "Let's go!";

  }else{
    return; // No milestone for other days
  }

  // Trigger the Bottom Sheet we designed
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    builder: (context) => MilestoneBottomSheet(
      icon: icon,
      title: title,
      description: desc,
      gradientColors: gradient,
      actionLabel: label,
    ),
  );
}