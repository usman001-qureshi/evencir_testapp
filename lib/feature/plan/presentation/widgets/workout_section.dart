import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_icons.dart';
import '../../data/model/workout_model.dart';

class WorkoutCard extends StatelessWidget {
  const WorkoutCard({
    super.key,
    required this.workout,
    this.opacity = 1.0,
    this.animate = true,
  });

  final WorkoutItem workout;
  final double opacity;
  final bool animate;
  @override
  Widget build(BuildContext context) {
    final isLeg = workout.type == 'leg';
    final card = Opacity(
      opacity: opacity,
      child: Container(
        padding: const EdgeInsets.only(
          left: 7.3,
          top: 12,
          bottom: 12,
          right: 16,
        ),
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.backgroundSurface,
          borderRadius: BorderRadius.circular(8),
          border: Border(
            left: BorderSide(width: 7, color: AppColors.textPrimary),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SvgPicture.asset(AppIcons.dotsIcon),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 95,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 3,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(3),
                      color: isLeg
                          ? AppColors.accentBlueDark.withOpacity(0.17)
                          : AppColors.selectedBorder.withOpacity(0.17),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          isLeg ? AppIcons.legWorkout : AppIcons.armWorkout,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          isLeg ? 'Leg Workout' : 'Arms Workout',
                          style: TextStyle(
                            color: isLeg
                                ? AppColors.accentBlueDark
                                : AppColors.selectedBorder,
                            fontWeight: FontWeight.w600,
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        workout.name,
                        style: TextStyle(
                          color: AppColors.offWhite,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Text(
                        workout.duration,
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );

    if (!animate) return card;
    return card
        .animate()
        .shimmer(
      duration: 900.ms,
      color: AppColors.textPrimary.withOpacity(0.04),
    );
  }
}