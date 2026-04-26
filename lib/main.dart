import 'package:evencir_testapp/feature/bottom_navigationbar/presenation/pages/bottom_navigationbar.dart';
import 'package:evencir_testapp/core/constants/theme/dark_theme.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';

void main() {
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Evencir test App',
      theme: AppTheme.appTheme,
      home: MyBottomNavigationBar(),
    );
  }
}
