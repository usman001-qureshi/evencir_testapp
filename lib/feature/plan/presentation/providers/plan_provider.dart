import 'package:flutter/material.dart';

import 'package:evencir_testapp/core/constants/app_colors.dart';
import 'package:evencir_testapp/core/constants/app_icons.dart';
import 'package:hooks_riverpod/legacy.dart';
import '../../data/model/workout_model.dart';

class PlanNotifier extends StateNotifier<List<WeekData>> {
  PlanNotifier() : super([]) {
    state = _buildWeeks();
  }

  static const List<Color> _weekColors = [
    AppColors.accentBlueDark,
    AppColors.teal,
    AppColors.accentOrange,
    AppColors.accentSeaGreen,
  ];

  WorkoutItem _armWorkout() => WorkoutItem(
    type: 'arm',
    name: 'Arm Blaster',
    duration: '25m - 30m',
    badgeColor: AppColors.selectedBorder,
    borderColor: AppColors.textPrimary,
    icon: AppIcons.armWorkout,
  );

  WorkoutItem _legWorkout() => WorkoutItem(
    type: 'leg',
    name: 'Leg Day Blitz',
    duration: '25m - 30m',
    badgeColor: AppColors.accentBlueDark,
    borderColor: AppColors.textPrimary,
    icon: AppIcons.legWorkout,
  );

  List<WeekData> _buildWeeks() {
    final now = DateTime.now();
    final firstOfMonth = DateTime(now.year, now.month, 1);
    final lastOfMonth = DateTime(now.year, now.month + 1, 0);

    final int firstWeekday = firstOfMonth.weekday;
    DateTime cursor = firstOfMonth.subtract(Duration(days: firstWeekday - 1));

    final List<WeekData> weeks = [];
    int weekIndex = 0;

    while (cursor.isBefore(lastOfMonth) ||
        cursor.isAtSameMomentAs(lastOfMonth)) {
      if (weekIndex >= 4) break;

      final weekStart = cursor;
      final weekEnd = cursor.add(const Duration(days: 6));
      final List<WorkoutItem?> workouts = List.filled(7, null);
      workouts[0] = _armWorkout();
      workouts[3] = _legWorkout();

      weeks.add(
        WeekData(
          weekNumber: weekIndex + 1,
          totalWeeks: 4,
          startDate: weekStart,
          endDate: weekEnd,
          accentColor: _weekColors[weekIndex % _weekColors.length],
          workouts: workouts,
        ),
      );

      cursor = cursor.add(const Duration(days: 7));
      weekIndex++;
    }

    return weeks;
  }

  void swapWorkouts(int weekIndex, int fromDay, int toDay) {
    final newState = List<WeekData>.from(state);
    newState[weekIndex] = newState[weekIndex].withSwappedWorkouts(
      fromDay,
      toDay,
    );
    state = newState;
  }
}

final planProvider = StateNotifierProvider<PlanNotifier, List<WeekData>>(
  (ref) => PlanNotifier(),
);
