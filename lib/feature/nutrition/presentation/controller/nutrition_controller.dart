import 'dart:async';

import 'package:evencir_testapp/core/shared/models/view_model.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/legacy.dart';

import '../../../../core/constants/app_icons.dart';
import '../../../../core/constants/bottom_sheets/date_picker.dart';

final nutritionVmProvider = ChangeNotifierProvider<NutritionController>(
  (ref) => NutritionController(),
);

class NutritionController extends ViewModel {
  DateTime _selectedDate = DateTime.now();

  DateTime get selectedDate => _selectedDate;
  Timer? _clockTimer;

  NutritionController() {
    _clockTimer = Timer.periodic(const Duration(minutes: 1), (_) {
      notifyListeners();
    });
  }

  int getWeekOfMonth(DateTime date) {
    return ((date.day - 1) ~/ 7) + 1;
  }

  int getTotalWeeksInMonth(DateTime date) {
    final daysInMonth = DateTime(date.year, date.month + 1, 0).day;
    return ((daysInMonth - 1) ~/ 7) + 1;
  }

  String get weekLabel {
    final current = getWeekOfMonth(_selectedDate);
    final total = getTotalWeeksInMonth(_selectedDate);
    return 'Week $current/$total';
  }

  List<DateTime> get currentWeekDates {
    final weekStart = _selectedDate.subtract(
      Duration(days: _selectedDate.weekday - 1),
    );
    return List.generate(7, (i) => weekStart.add(Duration(days: i)));
  }

  Future<void> showCalendarBottomSheet({
    required BuildContext context,
    DateTime? initialDate,
  }) async {
    final picked = await showModalBottomSheet<DateTime>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (_) =>
          CalendarBottomSheet(initialDate: initialDate ?? _selectedDate),
    );

    if (picked != null) {
      _selectedDate = picked;
      notifyListeners();
    }
  }

  void selectDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }

  String get timeOfDayIcon {
    final hour = DateTime.now().hour;
    return (hour >= 6 && hour < 18) ? AppIcons.sunIcon : AppIcons.moonIcon;
  }

  String get temperatureTimeLabel {
    final hour = DateTime.now().hour;
    if (hour >= 6 && hour < 12) return 'Morning';
    if (hour >= 12 && hour < 18) return 'Afternoon';
    if (hour >= 18 && hour < 21) return 'Evening';
    return 'Night';
  }

  @override
  void dispose() {
    _clockTimer?.cancel();
    super.dispose();
  }
}
