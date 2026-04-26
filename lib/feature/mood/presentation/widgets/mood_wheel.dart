import 'package:evencir_testapp/core/constants/app_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'dart:math' as math;
import 'package:evencir_testapp/core/constants/app_colors.dart';

class MoodWheelWidget extends StatefulWidget {
  const MoodWheelWidget({super.key});

  @override
  State<MoodWheelWidget> createState() => _MoodWheelWidgetState();
}

class _MoodWheelWidgetState extends State<MoodWheelWidget> {
  double _angle = -math.pi / 7;

  static final List<_MoodData> _moods = [
    _MoodData(
      label: 'Calm',
      color: AppColors.accentSeaGreen,
      imagePath: AppIcons.calmFace,
      startAngle: -math.pi / 2,
    ),
    _MoodData(
      label: 'Content',
      color: AppColors.accentLavender,
      imagePath: AppIcons.contentFace,
      startAngle: 0,
    ),
    _MoodData(
      label: 'Peaceful',
      color: AppColors.accentPink,
      imagePath: AppIcons.peacefulFace,
      startAngle: math.pi / 2,
    ),
    _MoodData(
      label: 'Happy',
      color: AppColors.accentOrange,
      imagePath: AppIcons.happyFace,
      startAngle: math.pi,
    ),
  ];

  int _currentMoodIndex = 0;

  int _getMoodIndexFromAngle(double angle) {
    double normalized = angle % (2 * math.pi);
    if (normalized < 0) normalized += 2 * math.pi;
    double offsetAngle = (normalized + math.pi / 2) % (2 * math.pi);
    return (offsetAngle / (math.pi / 2)).floor() % 4;
  }

  void _onPanUpdate(DragUpdateDetails details, Offset center) {
    final dx = details.localPosition.dx - center.dx;
    final dy = details.localPosition.dy - center.dy;
    setState(() {
      _angle = math.atan2(dy, dx);
      _currentMoodIndex = _getMoodIndexFromAngle(_angle);
    });
  }

  @override
  Widget build(BuildContext context) {
    final mood = _moods[_currentMoodIndex];

    // ── Wheel size ──────────────────────────────────────────────────────────
    const double wheelSize = 250;
    const double strokeWidth = 30;
    const double outerRadius = wheelSize / 2;
    const double innerRadius = outerRadius - strokeWidth;
    const double trackRadius = innerRadius + strokeWidth / 2;

    const double faceSize = (innerRadius - 10) * 2;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: wheelSize,
          height: wheelSize,
          child: GestureDetector(
            onPanUpdate: (details) => _onPanUpdate(
              details,
              const Offset(wheelSize / 2, wheelSize / 2),
            ),
            child: CustomPaint(
              painter: _MoodWheelPainter(
                angle: _angle,
                moods: _moods,
                strokeWidth: strokeWidth,
                outerRadius: outerRadius,
                innerRadius: innerRadius,
                trackRadius: trackRadius,
              ),
              child: Center(
                child: SizedBox(
                  width: faceSize,
                  height: faceSize,
                  child: Center(
                    child: SvgPicture.asset(
                      mood.imagePath,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          mood.label,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

// ── Painter ───────────────────────────────────────────────────────────────────

class _MoodWheelPainter extends CustomPainter {
  final double angle;
  final List<_MoodData> moods;
  final double strokeWidth;
  final double outerRadius;
  final double innerRadius;
  final double trackRadius;

  const _MoodWheelPainter({
    required this.angle,
    required this.moods,
    required this.strokeWidth,
    required this.outerRadius,
    required this.innerRadius,
    required this.trackRadius,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    // ── 1. Colored arc segments ──────────────────────────────────────────────
    for (int i = 0; i < moods.length; i++) {
      final paint = Paint()
        ..color = moods[i].color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.butt;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: trackRadius),
        moods[i].startAngle,
        math.pi / 2,
        false,
        paint,
      );
    }

    // ── 2. Divider lines — 3 per section ────────────────────────────────────
    final linePaint = Paint()
      ..color = Colors.white.withOpacity(0.22)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;

    for (int i = 0; i < moods.length; i++) {
      final sectionStart = moods[i].startAngle;
      for (int j = 1; j <= 3; j++) {
        final lineAngle = sectionStart + (math.pi / 2) * j / 4;
        canvas.drawLine(
          Offset(
            center.dx + innerRadius * math.cos(lineAngle),
            center.dy + innerRadius * math.sin(lineAngle),
          ),
          Offset(
            center.dx + outerRadius * math.cos(lineAngle),
            center.dy + outerRadius * math.sin(lineAngle),
          ),
          linePaint,
        );
      }
    }

    // ── 3. Thumb ─────────────────────────────────────────────────────────────
    final thumbCenter = Offset(
      center.dx + trackRadius * math.cos(angle),
      center.dy + trackRadius * math.sin(angle),
    );

    const double thumbRadius = 55 / 2;
    final shadow1Paint = Paint()
      ..color =
          const Color(0x1A000000)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);
    canvas.drawCircle(thumbCenter.translate(0, 2), thumbRadius, shadow1Paint);


    final shadow2Paint = Paint()
      ..color =
          const Color(0x17000000)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 7);
    canvas.drawCircle(thumbCenter.translate(0, 7), thumbRadius, shadow2Paint);


    canvas.drawCircle(
      thumbCenter,
      thumbRadius,
      Paint()..color = const Color(0xFFE2F0EE),
    );

    canvas.drawCircle(
      thumbCenter,
      thumbRadius,
      Paint()
        ..color = const Color(0xFFFDFDFD)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );
  }

  @override
  bool shouldRepaint(_MoodWheelPainter old) => old.angle != angle;
}

class _MoodData {
  final String label;
  final Color color;
  final String imagePath;
  final double startAngle;

  const _MoodData({
    required this.label,
    required this.color,
    required this.imagePath,
    required this.startAngle,
  });
}
