import 'package:evencir_testapp/core/constants/app_colors.dart';
import 'package:evencir_testapp/core/constants/app_fonts.dart';
import 'package:evencir_testapp/feature/mood/presentation/widgets/mood_background.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../widgets/info_pill.dart';
import '../widgets/logout_button.dart';
import '../widgets/section_label.dart';
import '../widgets/setting_widgets.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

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
      backgroundColor: Colors.black,
      extendBodyBehindAppBar: true,
      body: Stack(
        children: [
          MoodBackground(
            child: SizedBox(
              height: 220 + MediaQuery.of(context).padding.top,
              width: double.infinity,
            ),
          ).animate().fadeIn(duration: 600.ms),

          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    Text(
                          "Profile",
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontFamily: AppFonts.primaryFont,
                            fontWeight: FontWeight.w400,
                            fontSize: 32,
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

                    const SizedBox(height: 32),
                    Center(
                          child: Column(
                            children: [
                              // Avatar circle
                              Container(
                                width: 96,
                                height: 96,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: AppColors.accentSeaGreen.withOpacity(
                                    0.2,
                                  ),
                                  border: Border.all(
                                    color: AppColors.accentSeaGreen,
                                    width: 2.5,
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    "MU", // initials
                                    style: TextStyle(
                                      color: AppColors.accentSeaGreen,
                                      fontSize: 32,
                                      fontWeight: FontWeight.w600,
                                      fontFamily: AppFonts.primaryFont,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 16),
                              Text(
                                "Muhammad Usman",
                                style: TextStyle(
                                  color: AppColors.textPrimary,
                                  fontSize: 22,
                                  fontWeight: FontWeight.w600,
                                  fontFamily: AppFonts.primaryFont,
                                ),
                              ),

                              const SizedBox(height: 6),
                              Text(
                                "appcoder01@gmail.com",
                                style: TextStyle(
                                  color: AppColors.textPrimary.withOpacity(0.5),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),

                              const SizedBox(height: 20),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  InfoPill(
                                    icon: Icons.cake_outlined,
                                    label: "26 years",
                                  ),
                                  const SizedBox(width: 12),
                                  InfoPill(
                                    icon: Icons.person_outline,
                                    label: "Male",
                                  ),
                                ],
                              ),
                            ],
                          ),
                        )
                        .animate()
                        .fadeIn(duration: 600.ms, delay: 200.ms)
                        .slideY(
                          begin: 0.2,
                          end: 0,
                          duration: 600.ms,
                          delay: 200.ms,
                          curve: Curves.easeOut,
                        ),

                    const SizedBox(height: 40),
                    SectionLabel(
                      label: "Preferences",
                    ).animate().fadeIn(duration: 400.ms, delay: 300.ms),

                    const SizedBox(height: 12),
                    SettingsCard(
                          items: [
                            SettingsItem(
                              icon: Icons.notifications_outlined,
                              label: "Notifications",
                              onTap: () {},
                            ),
                            SettingsItem(
                              icon: Icons.lock_outline,
                              label: "Privacy & Security",
                              onTap: () {},
                            ),
                          ],
                        )
                        .animate()
                        .fadeIn(duration: 500.ms, delay: 350.ms)
                        .slideY(
                          begin: 0.15,
                          end: 0,
                          duration: 500.ms,
                          delay: 350.ms,
                          curve: Curves.easeOut,
                        ),

                    const SizedBox(height: 24),
                    SectionLabel(
                      label: "Support",
                    ).animate().fadeIn(duration: 400.ms, delay: 450.ms),
                    const SizedBox(height: 12),
                    SettingsCard(
                          items: [
                            SettingsItem(
                              icon: Icons.help_outline,
                              label: "About & Help",
                              onTap: () {},
                            ),
                          ],
                        )
                        .animate()
                        .fadeIn(duration: 500.ms, delay: 500.ms)
                        .slideY(
                          begin: 0.15,
                          end: 0,
                          duration: 500.ms,
                          delay: 500.ms,
                          curve: Curves.easeOut,
                        ),

                    const SizedBox(height: 32),
                    LogoutButton()
                        .animate()
                        .fadeIn(duration: 500.ms, delay: 600.ms)
                        .slideY(
                          begin: 0.3,
                          end: 0,
                          duration: 500.ms,
                          delay: 600.ms,
                          curve: Curves.easeOut,
                        ),

                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
