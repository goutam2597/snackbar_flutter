import 'package:material_ui/material_ui.dart';

/// Custom painter for a staggered halftone dot pattern fading right-to-left.
class DotPatternPainter extends CustomPainter {
  final Color color;
  final double spacing;

  const DotPatternPainter(this.color, {this.spacing = 12});

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width <= 0 || size.height <= 0) return;

    int row = 0;
    for (double y = spacing * 0.5; y < size.height + spacing; y += spacing) {
      final offsetX = row.isOdd ? spacing * 0.5 : 0.0;
      for (double x = offsetX; x < size.width + spacing; x += spacing) {
        final t = (x / size.width).clamp(0.0, 1.0);
        // Stronger on the right half so left-aligned text remains crisp
        final factor = 0.25 + (t * t) * 0.95;
        final radius = (1.1 + t * 2.1).clamp(0.8, 3.4);
        final paint = Paint()
          ..color = color.withValues(alpha: (color.a * factor).clamp(0.0, 1.0))
          ..style = PaintingStyle.fill
          ..isAntiAlias = true;
        canvas.drawCircle(Offset(x, y), radius, paint);
      }
      row++;
    }
  }

  @override
  bool shouldRepaint(DotPatternPainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.spacing != spacing;
}
