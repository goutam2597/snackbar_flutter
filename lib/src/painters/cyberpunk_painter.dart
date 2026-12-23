import 'package:material_ui/material_ui.dart';

/// Custom painter for sci-fi cyberpunk HUD borders, reticles, and scanlines.
class CyberpunkPainter extends CustomPainter {
  final Color accentColor;
  final Color secondaryColor;
  final double cutSize;

  const CyberpunkPainter({
    required this.accentColor,
    required this.secondaryColor,
    this.cutSize = 14,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final c = cutSize;

    // Subtle horizontal scanlines
    final scanPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.03)
      ..strokeWidth = 1;
    for (double y = 4; y < h; y += 4) {
      canvas.drawLine(Offset(0, y), Offset(w, y), scanPaint);
    }

    // Outer chamfered glowing path
    final outline = Path()
      ..moveTo(c, 1)
      ..lineTo(w - 1, 1)
      ..lineTo(w - 1, h - c)
      ..lineTo(w - c, h - 1)
      ..lineTo(1, h - 1)
      ..lineTo(1, c)
      ..close();

    final glowPaint = Paint()
      ..color = accentColor.withValues(alpha: 0.45)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4);
    canvas.drawPath(outline, glowPaint);

    final borderPaint = Paint()
      ..shader = LinearGradient(
        colors: [accentColor, secondaryColor, accentColor],
      ).createShader(Rect.fromLTWH(0, 0, w, h))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;
    canvas.drawPath(outline, borderPaint);

    // Corner HUD bracket ticks
    final tickPaint = Paint()
      ..color = accentColor
      ..strokeWidth = 2.8
      ..strokeCap = StrokeCap.square;

    canvas.drawLine(const Offset(1, 20), const Offset(1, 13), tickPaint);
    canvas.drawLine(Offset(w - 22, 1), Offset(w - 1, 1), tickPaint);
    canvas.drawLine(Offset(w - 1, 1), Offset(w - 1, 16), tickPaint);

    final secTickPaint = Paint()
      ..color = secondaryColor
      ..strokeWidth = 2.8;
    canvas.drawLine(Offset(1, h - 1), Offset(26, h - 1), secTickPaint);
    canvas.drawLine(
      Offset(w - c - 24, h - 1),
      Offset(w - c, h - 1),
      secTickPaint,
    );
  }

  @override
  bool shouldRepaint(CyberpunkPainter oldDelegate) =>
      oldDelegate.accentColor != accentColor ||
      oldDelegate.secondaryColor != secondaryColor ||
      oldDelegate.cutSize != cutSize;
}
