import 'package:flutter/material.dart';

class MoodBackground extends StatelessWidget {
  const MoodBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: RadialGradient(
          center: Alignment.topCenter,
          radius: 1.2,
          colors: [
            Color(0xFF1A3D3F)
            , Color(0xFF0D2E30),
            Color(0xFF000000)],
          stops: [0.0, 0.35, 0.8],
        ),
      ),
      child: child,
    );
  }
}
