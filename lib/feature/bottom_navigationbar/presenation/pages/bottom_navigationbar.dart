import 'package:evencir_testapp/core/constants/app_colors.dart';
import 'package:evencir_testapp/core/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import '../controller/bottom_navigationbar_controller.dart';
import '../widgets/bottombar_items.dart';

class MyBottomNavigationBar extends HookConsumerWidget {
  const MyBottomNavigationBar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref
        .watch(bottomNavigationBarVmProvider)
        .selectedIndex;
    return Scaffold(
      bottomNavigationBar: Container(
        padding: EdgeInsets.symmetric(horizontal: 15),
        height: 78,
        width: double.infinity,
        decoration: BoxDecoration(
          border: Border(top: BorderSide(width: .5, color: AppColors.border)),
        ),
        child: SafeArea(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              BottomBarItems(
                onTap: () {
                  ref
                      .read(bottomNavigationBarVmProvider)
                      .changeSelectedIndex(0);
                },
                title: "Nutrition",
                icon: AppIcons.neutritionIcon,
                isSelected: selectedIndex == 0,
              ),
              BottomBarItems(
                onTap: () {
                  ref
                      .read(bottomNavigationBarVmProvider)
                      .changeSelectedIndex(1);
                },
                title: "Plan",
                icon: AppIcons.planIcon,
                isSelected: selectedIndex == 1,
              ),
              BottomBarItems(
                onTap: () {
                  ref
                      .read(bottomNavigationBarVmProvider)
                      .changeSelectedIndex(2);
                },
                title: "Mood",
                icon: AppIcons.moodIcon,
                isSelected: selectedIndex == 2,
              ),
              BottomBarItems(
                onTap: () {
                  ref
                      .read(bottomNavigationBarVmProvider)
                      .changeSelectedIndex(3);
                },
                title: "Profile",
                icon: AppIcons.profileIcon,
                isSelected: selectedIndex == 3,
              ),
            ],
          ),
        ),
      ),
      body: ref.read(bottomNavigationBarVmProvider).screens[selectedIndex],
    );
  }
}
