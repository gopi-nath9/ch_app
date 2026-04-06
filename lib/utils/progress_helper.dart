class HabitProgress {
  final int currentDay; // e.g., 2
  final int totalDays = 21;

  HabitProgress({required this.currentDay});

  int get completedDays => currentDay - 1;
  int get daysRemaining => totalDays - (currentDay - 1);
  double get progressPercent => (currentDay - 1) / totalDays;
}

