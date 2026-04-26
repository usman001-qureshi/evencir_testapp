import 'package:evencir_testapp/core/constants/app_colors.dart';
import 'package:flutter/material.dart';

class WaterIntakeGraph extends StatelessWidget {
  final double currentMl;
  final double maxLiters;

  const WaterIntakeGraph({
    super.key,
    this.currentMl = 0,
    this.maxLiters = 2,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Y-axis: labels + dotted vertical line + pills
          // Reduced width so label and pill are closer together
          SizedBox(
            width: 42,
            child: CustomPaint(
              painter: _YAxisPainter(
                currentMl: currentMl,
                maxLiters: maxLiters,
              ),
            ),
          ),
          SizedBox(width: 10,),
          Expanded(
            child: CustomPaint(
              painter: _BaselinePainter(),
              child: const Align(
                alignment: Alignment.bottomRight,
              ),
            ),
          ),
          SizedBox(width: 10,),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text("0ml",style: TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
                fontSize: 16
              ),),
            ],
          )

        ],
      ),
    );
  }
}

class _YAxisPainter extends CustomPainter {
  final double currentMl;
  final double maxLiters;

  _YAxisPainter({required this.currentMl, required this.maxLiters});

  @override
  void paint(Canvas canvas, Size size) {
    const Color blueColor = Color(0xFF4FC3F7);

    final double topY = 10.0;
    final double bottomY = size.height - 10.0;
    final double graphHeight = bottomY - topY;
    final double midY = topY + graphHeight / 2;

    // Label width (~28px for "2 L"), pill sits right after with 4px gap
    const double labelWidth = 28;
    const double gap = 4;
    final double pillX = labelWidth + gap + 10; // center of pill

    // "2 L" label — vertically centered with top pill
    _drawLabel(canvas, '2 L', Offset(0, topY - 7));
    // "0 L" label — vertically centered with bottom pill
    _drawLabel(canvas, '0 L', Offset(0, bottomY - 7));

    // Dotted vertical line — top section (2L pill to mid pill)
    _drawDottedLine(canvas, pillX, topY + 12, midY - 10, blueColor);

    // Dotted vertical line — bottom section (mid pill to 0L pill)
    _drawDottedLine(canvas, pillX, midY + 10, bottomY - 12, blueColor);

    // Pill at 2 L (top)
    _drawPill(canvas, Offset(pillX, topY), blueColor);

    // Small pill at midpoint (1 L) — no label
    _drawPill(canvas, Offset(pillX, midY), blueColor);

    // Pill at 0 L (bottom)
    _drawPill(canvas, Offset(pillX, bottomY), blueColor);

    // Pill at current intake level (if meaningfully above 0)
    final double currentLiters = currentMl / 1000.0;
    final double fraction = (currentLiters / maxLiters).clamp(0.0, 1.0);
    if (fraction > 0.03 && fraction < 0.97) {
      final double currentY = bottomY - fraction * graphHeight;
      if ((currentY - midY).abs() > 12) {
        _drawPill(canvas, Offset(pillX, currentY), blueColor);
      }
    }
  }

  void _drawDottedLine(Canvas canvas, double x, double startY, double endY, Color color) {
    final dotPaint = Paint()
      ..color = color.withOpacity(0.5)
      ..strokeWidth = 1.6
      ..strokeCap = StrokeCap.round;

    double y = startY;
    while (y < endY) {
      canvas.drawCircle(Offset(x, y), 1.2, dotPaint);
      y += 9;
    }
  }

  void _drawLabel(Canvas canvas, String text, Offset position) {
    final tp = TextPainter(
      text: TextSpan(
        text: text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(canvas, position);
  }

  void _drawPill(Canvas canvas, Offset center, Color color) {
    final paint = Paint()..color = color;
    const double pillW = 18;
    const double pillH = 7;
    final rect = RRect.fromRectAndRadius(
      Rect.fromCenter(center: center, width: pillW, height: pillH),
      const Radius.circular(pillH / 2),
    );
    canvas.drawRRect(rect, paint);
  }

  @override
  bool shouldRepaint(covariant _YAxisPainter old) =>
      old.currentMl != currentMl || old.maxLiters != maxLiters;
}

class _BaselinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final double bottomY = size.height - 10;
    final paint = Paint()
      ..color = const Color(0xFF363638)
      ..strokeWidth = 1;
    canvas.drawLine(Offset(0, bottomY), Offset(size.width, bottomY), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}