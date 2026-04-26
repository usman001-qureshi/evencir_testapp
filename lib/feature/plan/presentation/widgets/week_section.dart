import 'package:evencir_testapp/feature/plan/presentation/widgets/workout_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_colors.dart';
import '../../data/model/workout_model.dart';
import '../providers/plan_provider.dart';


const List<String> _dayNames = [
  'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun',
];

const List<String> _monthNames = [
  'January', 'February', 'March', 'April', 'May', 'June',
  'July', 'August', 'September', 'October', 'November', 'December',
];

String _formatDateRange(DateTime start, DateTime end) {
  if (start.month == end.month) {
    return '${_monthNames[start.month - 1]} ${start.day}–${end.day}';
  }
  return '${_monthNames[start.month - 1]} ${start.day} – '
      '${_monthNames[end.month - 1]} ${end.day}';
}

class WeekSection extends ConsumerWidget {
  const WeekSection({
    super.key,
    required this.weekIndex,
    required this.week,
  });

  final int weekIndex;
  final WeekData week;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weekDelay = (weekIndex * 100).ms;

    return Column(
      children: [
        _buildHeader(weekDelay),
        const SizedBox(height: 12),
        _buildDayList(context, ref, weekDelay),
        const SizedBox(height: 16.5),
      ],
    );
  }

  Widget _buildHeader(Duration weekDelay) {
    return Container(
      padding: const EdgeInsets.only(top: 16, bottom: 8, left: 24, right: 24),
      width: double.infinity,
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: week.accentColor, width: 3)),
        color: AppColors.backgroundSecondary,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Week ${week.weekNumber}/${week.totalWeeks}',
                style: TextStyle(
                  color: AppColors.textPrimary,
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                ),
              ),
              Text(
                _formatDateRange(week.startDate, week.endDate),
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: AppColors.lightGrey,
                ),
              ),
            ],
          ),
          Text(
            'Total: 60min',
            style: TextStyle(
              color: AppColors.lightGrey,
              fontWeight: FontWeight.w400,
              fontSize: 16,
            ),
          ),
        ],
      ),
    )
        .animate()
        .fadeIn(duration: 400.ms, delay: weekDelay)
        .slideY(begin: -0.08, curve: Curves.easeOut);
  }

  Widget _buildDayList(BuildContext context, WidgetRef ref, Duration weekDelay) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 7,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      itemBuilder: (context, dayIndex) {
        final date = week.startDate.add(Duration(days: dayIndex));
        final workout = week.workouts[dayIndex];
        final hasWorkout = workout != null;

        final rowDelay = weekDelay + (dayIndex * 40).ms;

        return Column(
          children: [
            DragTarget<Map<String, int>>(
              onWillAcceptWithDetails: (details) {
                final data = details.data;
                return data['weekIndex'] == weekIndex &&
                    data['dayIndex'] != dayIndex;
              },
              onAcceptWithDetails: (details) {
                final data = details.data;
                ref.read(planProvider.notifier).swapWorkouts(
                  weekIndex,
                  data['dayIndex']!,
                  dayIndex,
                );
              },
              builder: (context, candidateData, _) {
                final isDragOver = candidateData.isNotEmpty;
                return AnimatedContainer(
                  duration: 200.ms,
                  decoration: isDragOver
                      ? BoxDecoration(
                    color: AppColors.accentBlueDark.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(8),
                  )
                      : const BoxDecoration(),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 36,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              _dayNames[dayIndex],
                              style: TextStyle(
                                color: hasWorkout
                                    ? AppColors.textPrimary
                                    : AppColors.darkGreyText,
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Text(
                              '${date.day}',
                              style: TextStyle(
                                color: hasWorkout
                                    ? AppColors.textPrimary
                                    : AppColors.darkGreyText,
                                fontSize: 20,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      )
                          .animate()
                          .fadeIn(duration: 350.ms, delay: rowDelay)
                          .slideX(begin: -0.2, curve: Curves.easeOut),
                      const SizedBox(width: 12),

                      if (workout != null)
                        Expanded(
                          child: Draggable<Map<String, int>>(
                            data: {
                              'weekIndex': weekIndex,
                              'dayIndex': dayIndex,
                            },
                            feedback: Material(
                              color: Colors.transparent,
                              child: SizedBox(
                                width: MediaQuery.of(context).size.width - 96,
                                child: WorkoutCard(
                                  workout: workout,
                                  opacity: 0.85,
                                ),
                              ),
                            ),
                            childWhenDragging: WorkoutCard(
                              workout: workout,
                              opacity: 0.3,
                            ),
                            child: WorkoutCard(workout: workout),
                          ),
                        )
                            .animate()
                            .fadeIn(duration: 350.ms, delay: rowDelay)
                            .slideX(begin: 0.15, curve: Curves.easeOut)
                      else
                        const Expanded(child: SizedBox(height: 46)),
                    ],
                  ),
                );
              },
            ),
            const SizedBox(height: 16.5),
            if (dayIndex != 6)
              Container(
                height: 1,
                width: double.infinity,
                color: AppColors.darkBlue,
              )
                  .animate()
                  .fadeIn(duration: 300.ms, delay: rowDelay)
                  .scaleX(begin: 0, curve: Curves.easeOut),
            if (dayIndex != 6) const SizedBox(height: 16.5),
          ],
        );
      },
    );
  }
}