# Evencir — Fitness & Wellness App

A Flutter test project built as part of the Evencir interview assessment. The app covers four core wellness domains — Nutrition, Training, Mood, and Profile — with a dark-themed UI, smooth entrance animations, and a clean feature-based architecture.

---

## 📦 Download & Demo

[![Download APK](https://img.shields.io/badge/Download-APK-green?style=for-the-badge)](https://drive.google.com/file/d/18VhAeGs_z454PZ4MPTRvK29oJhx4R-YL/view?usp=sharing)

[▶️ Watch App Demo Video](https://drive.google.com/file/d/1VuKngNUtzqXgFz-Hz41R-EPnIza8Gj5G/view?usp=sharing)

[📸 View Screenshots](https://github.com/usman001-qureshi/evencir_testapp/tree/main/screenshots)

---

## 1. Dependencies Used & Why

| Package | Version | Why It Was Used |
|---|---|---|
| `hooks_riverpod` | ^3.3.1 | Main state management solution. Used to manage app-wide state such as the training plan and nutrition view model through `StateNotifier` providers and `ConsumerWidget`. |
| `flutter_hooks` | ^0.21.3+1 | Used alongside Riverpod (`HookConsumerWidget`) to simplify widget-level state and lifecycle logic without needing a full `StatefulWidget`. |
| `flutter_svg` | ^2.2.4 | All icons and face illustrations in the app are SVG files. This package renders them correctly at any resolution. |
| `flutter_animate` | ^4.5.2 | Used for all entrance animations across every screen — fade-ins, slide-ins, scale effects, and staggered list animations — with a clean chainable API. |
| `intl` | ^0.20.2 | Used in the Nutrition screen for formatting dates (e.g. `"Today, 26 Apr 2026"`, `"Mon, 21 Apr 2026"`) and week labels. |
| `flutter_launcher_icons` | ^0.14.4 | Used to generate the app launcher icon for both Android and iOS from a single source image. |
| `cupertino_icons` | ^1.0.8 | Provides iOS-style icons used in the Profile screen settings and info pills. |

---

## 2. Project Structure

```
lib/
├── core/
│   ├── constants/
│   │   ├── app_colors.dart       # All color definitions used across the app
│   │   ├── app_fonts.dart        # Font family name constants
│   │   ├── app_icons.dart        # Asset path constants for all SVG icons
│   │   ├── theme/
│   │   │   └── dark_theme.dart   # Global MaterialApp dark theme configuration
│   │   └── bottom_sheets/
│   │       └── date_picker.dart  # Reusable calendar bottom sheet
│   ├── routes/
│   │   └── app_navigators.dart   # Navigation helper methods
│   └── shared/
│       ├── models/
│       │   └── view_model.dart   # Base ViewModel class
│       └── widgets/
│           └── custom_button.dart # Reusable primary button widget
│
└── feature/
    ├── bottom_navigationbar/
    │   └── presentation/
    │       ├── controller/       # Manages active tab index state
    │       ├── pages/            # Root navigation shell (MyBottomNavigationBar)
    │       └── widgets/          # Individual bottom bar item widget
    │
    ├── nutrition/
    │   └── presentation/
    │       ├── controller/       # NutritionViewModel: selected date, week dates, time-of-day icon
    │       ├── pages/            # NutritionScreen: weekly date strip, workout card, insights
    │       └── widgets/          # WaterIntakeGraph custom painter
    │
    ├── plan/
    │   ├── data/
    │   │   └── model/            # WorkoutItem and WeekData data models
    │   └── presentation/
    │       ├── providers/        # PlanNotifier (StateNotifier) — builds weeks, handles drag-drop swaps
    │       ├── pages/            # PlanScreen: 4-week training calendar
    │       └── widgets/          # WeekSection and WorkoutCard widgets
    │
    ├── mood/
    │   └── presentation/
    │       ├── pages/            # MoodScreen: mood selection flow with Continue button
    │       └── widgets/          # MoodWheelWidget (custom painter + sweep gradient), MoodBackground
    │
    └── profile/
        └── presentation/
            ├── pages/            # ProfileScreen: avatar, user info, settings, logout
            └── widgets/          # InfoPill, SectionLabel, SettingsCard, LogoutButton
```

---

## 3. App Screenshots

> Screenshots are stored in the `/screenshots` folder of this repository.

[📸 View All Screenshots](https://github.com/usman001-qureshi/evencir_testapp/tree/main/screenshots)

| Nutrition | Bottom Sheet | Plan | Mood | Profile |
|---|---|---|---|---|
| ![Nutrition](screenshots/nutrition.png) | ![BottomSheet](screenshots/bottom_sheet.png) | ![Plan](screenshots/plan.png) | ![Mood](screenshots/mood.png) | ![Profile](screenshots/profile.png) |

---

## 4. App Demo Video

A full walkthrough of the app including all four screens, animations, the mood wheel interaction, and drag-and-drop workout rescheduling.

[▶️ Watch App Demo Video](https://drive.google.com/file/d/1VuKngNUtzqXgFz-Hz41R-EPnIza8Gj5G/view?usp=sharing)

---

## 5. Download APK

Install directly on any Android device (no Play Store needed).

[⬇️ Download app-release.apk](https://drive.google.com/file/d/18VhAeGs_z454PZ4MPTRvK29oJhx4R-YL/view?usp=sharing)

---

## Getting Started (for developers)

```bash
# Clone the repo
git clone https://github.com/usman001-qureshi/evencir_testapp.git
cd evencir_testapp

# Install dependencies
flutter pub get

# Run on connected device or emulator
flutter run

# Build release APK
flutter build apk --release
```

> **Note:** This is a UI prototype. All data (workouts, nutrition stats, user profile) is static. There is no backend or authentication integration. The app is dark-theme only.