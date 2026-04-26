import 'package:evencir_testapp/core/constants/app_colors.dart';
import 'package:evencir_testapp/core/constants/app_fonts.dart';
import 'package:evencir_testapp/core/shared/widgets/custom_button.dart';
import 'package:evencir_testapp/feature/mood/presentation/widgets/mood_background.dart';
import 'package:evencir_testapp/feature/mood/presentation/widgets/mood_wheel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';

class MoodScreen extends StatelessWidget {
  const MoodScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
    );

    return Scaffold(
      backgroundColor: Colors.transparent,
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          MoodBackground(
            child: SizedBox(
              height: 170 + MediaQuery.of(context).padding.top,
              width: double.infinity,
            ),
          ).animate().fadeIn(duration: 600.ms),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 20),

                  Text(
                        "Mood",
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontFamily: AppFonts.primaryFont,
                          fontWeight: FontWeight.w400,
                          fontSize: 30,
                        ),
                      )
                      .animate()
                      .fadeIn(duration: 500.ms, delay: 100.ms)
                      .slideY(
                        begin: -0.3,
                        end: 0,
                        duration: 500.ms,
                        delay: 100.ms,
                        curve: Curves.easeOut,
                      ),

                  const SizedBox(height: 16),

                  Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          "Start your day",
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      )
                      .animate()
                      .fadeIn(duration: 500.ms, delay: 200.ms)
                      .slideX(
                        begin: -0.2,
                        end: 0,
                        duration: 500.ms,
                        delay: 200.ms,
                        curve: Curves.easeOut,
                      ),

                  const SizedBox(height: 12),

                  Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          "How are you feeling at the Moment?",
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w600,
                            fontSize: 22,
                          ),
                        ),
                      )
                      .animate()
                      .fadeIn(duration: 500.ms, delay: 300.ms)
                      .slideX(
                        begin: -0.2,
                        end: 0,
                        duration: 500.ms,
                        delay: 300.ms,
                        curve: Curves.easeOut,
                      ),

                  const SizedBox(height: 38),
                  Center(
                    child: const MoodWheelWidget()
                        .animate()
                        .fadeIn(duration: 600.ms, delay: 400.ms)
                        .scale(
                          begin: const Offset(0.8, 0.8),
                          end: const Offset(1.0, 1.0),
                          duration: 600.ms,
                          delay: 400.ms,
                          curve: Curves.easeOutBack,
                        ),
                  ),

                  const Spacer(),
                  CustomButton(title: "Continue", onTap: () {})
                      .animate()
                      .fadeIn(duration: 500.ms, delay: 600.ms)
                      .slideY(
                        begin: 0.4,
                        end: 0,
                        duration: 500.ms,
                        delay: 600.ms,
                        curve: Curves.easeOut,
                      ),

                  const SizedBox(height: 19),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
