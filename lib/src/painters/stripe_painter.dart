import 'package:material_ui/material_ui.dart';

/// Custom painter for crisp diagonal stripes.
class StripePainter extends CustomPainter {
  final Color color;
  final double stripeWidth;
  final double gap;

  const StripePainter(this.color, {this.stripeWidth = 10, this.gap = 14});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final step = stripeWidth + gap;
    for (double x = -size.height; x < size.width + size.height; x += step) {
      final path = Path()
        ..moveTo(x, size.height)
        ..lineTo(x + size.height * 0.72, 0)
        ..lineTo(x + size.height * 0.72 + stripeWidth, 0)
        ..lineTo(x + stripeWidth, size.height)
        ..close();
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(StripePainter oldDelegate) =>
      oldDelegate.color != color ||
      oldDelegate.stripeWidth != stripeWidth ||
      oldDelegate.gap != gap;
}
