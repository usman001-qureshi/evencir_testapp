import 'package:evencir_testapp/core/constants/app_colors.dart';
import 'package:evencir_testapp/core/constants/app_fonts.dart';
import 'package:evencir_testapp/core/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:intl/intl.dart';

import '../controller/nutrition_controller.dart';
import '../widgets/water_graph.dart';

class NeutritionScreen extends HookConsumerWidget {
  const NeutritionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final vm = ref.watch(nutritionVmProvider);

    final selectedDate = vm.selectedDate;
    final weekDates = vm.currentWeekDates;

    final now = DateTime.now();
    final isToday =
        selectedDate.year == now.year &&
        selectedDate.month == now.month &&
        selectedDate.day == now.day;

    final dateLabel = isToday
        ? 'Today, ${DateFormat('d MMM yyyy').format(selectedDate)}'
        : DateFormat('EEE, d MMM yyyy').format(selectedDate);

    const dayLabels = ['M', 'T', 'W', 'TH', 'F', 'SA', 'SU'];

    return Scaffold(
      backgroundColor: AppColors.backgroundPrimary,
      appBar: AppBar(
        scrolledUnderElevation: 0,
        surfaceTintColor: Colors.transparent,
        backgroundColor: Colors.transparent,
        shadowColor: Colors.transparent,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: Colors.transparent,
          statusBarIconBrightness: Brightness.light,
          statusBarBrightness: Brightness.dark,
        ),
        elevation: 0,
        titleSpacing: 24,
        title:
            Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    SvgPicture.asset(AppIcons.bellIcon),
                    InkWell(
                      radius: 10,
                      borderRadius: BorderRadius.circular(10),
                      onTap: () {
                        vm.showCalendarBottomSheet(
                          context: context,
                          initialDate: selectedDate,
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.all(2.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            SvgPicture.asset(AppIcons.clockIcon),
                            const SizedBox(width: 6),

                            Text(
                              vm.weekLabel,
                              style: TextStyle(
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                                fontFamily: AppFonts.primaryFont,
                              ),
                            ),
                            const SizedBox(width: 6),
                            SvgPicture.asset(AppIcons.dropdownIcon),
                          ],
                        ),
                      ),
                    ),
                    SvgPicture.asset(
                      AppIcons.bellIcon,
                      color: Colors.transparent,
                    ),
                  ],
                )
                .animate()
                .fadeIn(duration: 400.ms)
                .slideY(begin: -0.3, end: 0, curve: Curves.easeOut),
        leading: const Text(''),
        leadingWidth: 0,
        actionsPadding: EdgeInsets.zero,
        centerTitle: false,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 24),

                Text(
                      dateLabel,
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                        fontFamily: AppFonts.primaryFont,
                      ),
                    )
                    .animate()
                    .fadeIn(delay: 100.ms, duration: 400.ms)
                    .slideX(begin: -0.2, end: 0, curve: Curves.easeOut),

                const SizedBox(height: 16),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(7, (index) {
                    final dayDate = weekDates[index];
                    final isSelected =
                        dayDate.year == selectedDate.year &&
                        dayDate.month == selectedDate.month &&
                        dayDate.day == selectedDate.day;

                    return GestureDetector(
                      onTap: () {
                        ref.read(nutritionVmProvider).selectDate(dayDate);
                      },
                      child:
                          Column(
                                children: [
                                  Text(
                                    dayLabels[index],
                                    style: TextStyle(
                                      color: AppColors.textPrimary,
                                      fontWeight: FontWeight.w700,
                                      fontSize: 12,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Container(
                                    height: 36,
                                    width: 36,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: isSelected
                                          ? const Color(
                                              0xFF20B76F,
                                            ).withOpacity(0.19)
                                          : AppColors.backgroundSurface,
                                      border: isSelected
                                          ? Border.all(
                                              color: const Color(0xFF20B76F),
                                              width: 2,
                                            )
                                          : null,
                                    ),
                                    child: Center(
                                      child: Text(
                                        '${dayDate.day}',
                                        style: TextStyle(
                                          color: AppColors.textPrimary,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 5),
                                  isSelected
                                      ? Container(
                                          height: 5,
                                          width: 5,
                                          decoration: const BoxDecoration(
                                            color: Color(0xFF20B76F),
                                            shape: BoxShape.circle,
                                          ),
                                        )
                                      : const SizedBox(height: 5),
                                ],
                              )
                              .animate()
                              .fadeIn(
                                delay: Duration(milliseconds: 150 + index * 60),
                                duration: 350.ms,
                              )
                              .slideY(
                                begin: 0.4,
                                end: 0,
                                delay: Duration(milliseconds: 150 + index * 60),
                                curve: Curves.easeOut,
                              ),
                    );
                  }),
                ),

                const SizedBox(height: 16),

                Center(
                  child: Container(
                    height: 5,
                    width: 32,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: AppColors.darkBlue,
                    ),
                  ),
                ).animate().fadeIn(delay: 600.ms, duration: 400.ms),

                const SizedBox(height: 24),

                Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Workouts',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w600,
                            fontSize: 23,
                          ),
                        ),
                        Row(
                          children: [
                            SvgPicture.asset(vm.timeOfDayIcon),
                            const SizedBox(width: 10),
                            Text(
                              '9°',
                              style: TextStyle(
                                color: AppColors.textPrimary,
                                fontWeight: FontWeight.w500,
                                fontSize: 23,
                              ),
                            ),
                          ],
                        ),
                      ],
                    )
                    .animate()
                    .fadeIn(delay: 650.ms, duration: 400.ms)
                    .slideX(begin: -0.2, end: 0, curve: Curves.easeOut),

                const SizedBox(height: 24),

                Container(
                      padding: const EdgeInsets.all(15),
                      height: 84,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        color: AppColors.backgroundSurface,
                        borderRadius: BorderRadius.circular(8),
                        border: Border(
                          left: BorderSide(width: 7, color: AppColors.blue),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '${DateFormat('MMMM d').format(selectedDate)} - 25m - 30m',
                                style: TextStyle(
                                  color: AppColors.textPrimary,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                'Upper Body',
                                style: TextStyle(
                                  color: AppColors.textPrimary,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 24,
                                  letterSpacing: -2,
                                ),
                              ),
                            ],
                          ),
                          SvgPicture.asset(AppIcons.rightArrow),
                        ],
                      ),
                    )
                    .animate()
                    .fadeIn(delay: 750.ms, duration: 450.ms)
                    .slideX(begin: 0.3, end: 0, curve: Curves.easeOut),

                const SizedBox(height: 32),

                Text(
                      'My Insights',
                      style: TextStyle(
                        color: AppColors.textPrimary,
                        fontWeight: FontWeight.w600,
                        fontSize: 23,
                      ),
                    )
                    .animate()
                    .fadeIn(delay: 850.ms, duration: 400.ms)
                    .slideX(begin: -0.2, end: 0, curve: Curves.easeOut),

                const SizedBox(height: 24),

                Row(
                  children: [
                    Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(13),
                            height: 151,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6.89),
                              color: AppColors.backgroundSurface,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      '550',
                                      style: TextStyle(
                                        color: AppColors.textPrimary,
                                        fontSize: 30,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(width: 1),
                                    Text(
                                      'calories',
                                      style: TextStyle(
                                        color: AppColors.textPrimary,
                                        fontSize: 17,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 5),
                                Text(
                                  '1950 Remaining',
                                  style: TextStyle(
                                    color: AppColors.textSecondary,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 13,
                                  ),
                                ),
                                const Spacer(),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      '0',
                                      style: TextStyle(
                                        color: AppColors.textGrey,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Text(
                                      '2500',
                                      style: TextStyle(
                                        color: AppColors.textGrey,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 2),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(6),
                                  child: SizedBox(
                                    height: 8,
                                    child: Stack(
                                      children: [
                                        Container(
                                          width: double.infinity,
                                          color: AppColors.inactiveColor,
                                        ),
                                        FractionallySizedBox(
                                          alignment: Alignment.centerLeft,
                                          widthFactor: 0.3,
                                          child: Container(
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(6),
                                              gradient: LinearGradient(
                                                colors: AppColors.gradientOcean,
                                              ),
                                            ),
                                          ),
                                        ).animate().scaleX(
                                          begin: 0,
                                          end: 1,
                                          delay: 1200.ms,
                                          duration: 800.ms,
                                          alignment: Alignment.centerLeft,
                                          curve: Curves.easeOutCubic,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                        .animate()
                        .fadeIn(delay: 950.ms, duration: 450.ms)
                        .slideY(
                          begin: 0.3,
                          end: 0,
                          delay: 950.ms,
                          curve: Curves.easeOut,
                        ),

                    const SizedBox(width: 12),

                    Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(13),
                            height: 151,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6.89),
                              color: AppColors.backgroundSurface,
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text(
                                      '75',
                                      style: TextStyle(
                                        color: AppColors.textPrimary,
                                        fontSize: 30.0,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(width: 1),
                                    Text(
                                      'kg',
                                      style: TextStyle(
                                        color: AppColors.textPrimary,
                                        fontSize: 17,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 5),
                                Row(
                                  children: [
                                    CircleAvatar(
                                          radius: 10,
                                          backgroundColor:
                                              AppColors.brandPrimaryDark,
                                          child: SvgPicture.asset(
                                            AppIcons.upArrow,
                                          ),
                                        )
                                        .animate(
                                          onPlay: (c) => c.repeat(
                                            reverse: true,
                                            period: 1500.ms,
                                          ),
                                        )
                                        .moveY(
                                          begin: 0,
                                          end: -3,
                                          duration: 750.ms,
                                          curve: Curves.easeInOut,
                                        ),
                                    const SizedBox(width: 8),
                                    Text(
                                      '+1.6kg',
                                      style: TextStyle(
                                        color: AppColors.textSecondary,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ],
                                ),
                                const Spacer(),
                                Text(
                                  'Weight',
                                  style: TextStyle(
                                    color: AppColors.textPrimary,
                                    fontSize: 17,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        )
                        .animate()
                        .fadeIn(delay: 1050.ms, duration: 450.ms)
                        .slideY(
                          begin: 0.3,
                          end: 0,
                          delay: 1050.ms,
                          curve: Curves.easeOut,
                        ),
                  ],
                ),

                const SizedBox(height: 12),

                Container(
                      height: 193,
                      width: double.infinity,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6.89),
                        color: AppColors.backgroundSurface,
                      ),
                      child: Column(
                        children: [
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(
                                top: 13,
                                left: 13,
                                right: 13,
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                              '0%',
                                              style: TextStyle(
                                                color: AppColors.accentBlue,
                                                fontWeight: FontWeight.w600,
                                                fontSize: 30,
                                              ),
                                            )
                                            .animate()
                                            .fadeIn(
                                              delay: 1250.ms,
                                              duration: 400.ms,
                                            )
                                            .scale(
                                              begin: const Offset(0.6, 0.6),
                                              end: const Offset(1.0, 1.0),
                                              delay: 1250.ms,
                                              duration: 400.ms,
                                              curve: Curves.easeOutBack,
                                            ),
                                        const Spacer(),
                                        Text(
                                          'Hydration',
                                          style: TextStyle(
                                            color: AppColors.textPrimary,
                                            fontWeight: FontWeight.w700,
                                            fontSize: 18,
                                          ),
                                        ),
                                        Text(
                                          'Log Now',
                                          style: TextStyle(
                                            color: AppColors.textGrey,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Expanded(
                                    child:
                                        WaterIntakeGraph(
                                              maxLiters: 2.0,
                                              currentMl: 0,
                                            )
                                            .animate()
                                            .fadeIn(
                                              delay: 1300.ms,
                                              duration: 500.ms,
                                            )
                                            .slideX(
                                              begin: 0.4,
                                              end: 0,
                                              delay: 1300.ms,
                                              duration: 500.ms,
                                              curve: Curves.easeOut,
                                            ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 13),
                          Container(
                                height: 42,
                                width: double.infinity,
                                decoration: BoxDecoration(
                                  color: AppColors.accentTeal,
                                  borderRadius: const BorderRadius.vertical(
                                    bottom: Radius.circular(6.89),
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    '500 ml added to water log',
                                    style: TextStyle(
                                      color: AppColors.textPrimary,
                                      fontWeight: FontWeight.w400,
                                      fontSize: 12,
                                    ),
                                  ),
                                ),
                              )
                              .animate()
                              .fadeIn(delay: 1450.ms, duration: 400.ms)
                              .slideY(
                                begin: 1.0,
                                end: 0,
                                delay: 1450.ms,
                                duration: 400.ms,
                                curve: Curves.easeOut,
                              ),
                        ],
                      ),
                    )
                    .animate()
                    .fadeIn(delay: 1150.ms, duration: 450.ms)
                    .slideY(
                      begin: 0.3,
                      end: 0,
                      delay: 1150.ms,
                      curve: Curves.easeOut,
                    ),

                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
