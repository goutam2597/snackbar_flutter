import 'package:material_ui/material_ui.dart';

/// Custom painter for a smooth curved speech bubble tail.
class BubbleTailPainter extends CustomPainter {
  final Color color;

  const BubbleTailPainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;

    final path = Path()
      ..moveTo(size.width, 0)
      ..lineTo(size.width, size.height)
      ..quadraticBezierTo(size.width * 0.35, size.height * 0.98, 0, size.height)
      ..quadraticBezierTo(
        size.width * 0.55,
        size.height * 0.55,
        size.width * 0.68,
        0,
      )
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(BubbleTailPainter oldDelegate) =>
      oldDelegate.color != color;
}
