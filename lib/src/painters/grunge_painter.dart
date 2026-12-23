import 'package:material_ui/material_ui.dart';

/// Custom painter for a subtle distressed grunge grain and scratch overlay.
class GrungePainter extends CustomPainter {
  final Color color;

  const GrungePainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final dotPaint = Paint()..style = PaintingStyle.fill;
    final linePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.0
      ..strokeCap = StrokeCap.round;

    // Deterministic pseudo-random speckle & micro-scratch pattern
    int seed = 1337;
    double nextRand() {
      seed = (seed * 1103515245 + 12345) & 0x7fffffff;
      return seed / 0x7fffffff;
    }

    for (int i = 0; i < 65; i++) {
      final x = nextRand() * size.width;
      final y = nextRand() * size.height;
      final r = 0.6 + nextRand() * 2.2;
      final alpha = (0.06 + nextRand() * 0.14).clamp(0.0, 1.0);
      dotPaint.color = color.withValues(alpha: alpha);
      canvas.drawCircle(Offset(x, y), r, dotPaint);
    }

    for (int i = 0; i < 8; i++) {
      final x = nextRand() * size.width;
      final y = nextRand() * size.height;
      final dx = (nextRand() - 0.5) * 38;
      final dy = (nextRand() - 0.5) * 8;
      linePaint.color = color.withValues(alpha: 0.08 + nextRand() * 0.08);
      canvas.drawLine(Offset(x, y), Offset(x + dx, y + dy), linePaint);
    }

    // Subtle distressed corner ink stamps
    final stampPaint = Paint()
      ..color = color.withValues(alpha: 0.12)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawRect(
      Rect.fromLTWH(5, 5, size.width - 10, size.height - 10),
      stampPaint,
    );
  }

  @override
  bool shouldRepaint(GrungePainter oldDelegate) => oldDelegate.color != color;
}
