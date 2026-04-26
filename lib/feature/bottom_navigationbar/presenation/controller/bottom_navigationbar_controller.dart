import 'package:evencir_testapp/core/shared/models/view_model.dart';
import 'package:evencir_testapp/feature/mood/presentation/pages/mood_screen.dart';
import 'package:evencir_testapp/feature/nutrition/presentation/pages/neutrition_screen.dart';
import 'package:evencir_testapp/feature/plan/presentation/pages/plan_screen.dart';
import 'package:evencir_testapp/feature/profile/presentation/pages/profile_screen.dart';
import 'package:flutter/cupertino.dart';
import 'package:hooks_riverpod/legacy.dart';

final bottomNavigationBarVmProvider =
    ChangeNotifierProvider<BottomNavigationBarController>((ref) {
      return BottomNavigationBarController();
    });

class BottomNavigationBarController extends ViewModel {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    NeutritionScreen(),
    PlanScreen(),
    MoodScreen(),
    ProfileScreen(),
  ];

  List<Widget> get screens => _screens;

  int get selectedIndex => _selectedIndex;

  void changeSelectedIndex(int value) {
    _selectedIndex = value;
    notifyListeners();
  }
}
