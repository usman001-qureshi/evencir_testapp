import 'dart:ui';

class WorkoutItem {
  final String type;
  final String name;
  final String duration;
  final Color badgeColor;
  final Color borderColor;
  final String icon;

  WorkoutItem({
    required this.type,
    required this.name,
    required this.duration,
    required this.badgeColor,
    required this.borderColor,
    required this.icon,
  });

  WorkoutItem copyWith({
    String? type,
    String? name,
    String? duration,
    Color? badgeColor,
    Color? borderColor,
    String? icon,
  }) {
    return WorkoutItem(
      type: type ?? this.type,
      name: name ?? this.name,
      duration: duration ?? this.duration,
      badgeColor: badgeColor ?? this.badgeColor,
      borderColor: borderColor ?? this.borderColor,
      icon: icon ?? this.icon,
    );
  }
}

class WeekData {
  final int weekNumber;
  final int totalWeeks;
  final DateTime startDate;
  final DateTime endDate;
  final Color accentColor;
  final List<WorkoutItem?> workouts;

  WeekData({
    required this.weekNumber,
    required this.totalWeeks,
    required this.startDate,
    required this.endDate,
    required this.accentColor,
    required this.workouts,
  });


  WeekData withSwappedWorkouts(int fromDay, int toDay) {
    final newWorkouts = List<WorkoutItem?>.from(workouts);
    final tmp = newWorkouts[toDay];
    newWorkouts[toDay] = newWorkouts[fromDay];
    newWorkouts[fromDay] = tmp;
    return WeekData(
      weekNumber: weekNumber,
      totalWeeks: totalWeeks,
      startDate: startDate,
      endDate: endDate,
      accentColor: accentColor,
      workouts: newWorkouts,
    );
  }
}