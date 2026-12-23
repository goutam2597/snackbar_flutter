import 'package:material_ui/material_ui.dart';

/// Custom painter for an authentic 8-bit retro pixel dialog border with bevel.
class PixelBorderPainter extends CustomPainter {
  final Color borderColor;
  final Color highlightColor;
  final Color shadeColor;
  final double pixelSize;

  const PixelBorderPainter({
    required this.borderColor,
    required this.highlightColor,
    required this.shadeColor,
    this.pixelSize = 4,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final p = pixelSize;
    final w = size.width;
    final h = size.height;

    final borderPaint = Paint()..color = borderColor;
    final hiPaint = Paint()..color = highlightColor;
    final shPaint = Paint()..color = shadeColor;

    // Outer stepped pixel outline (top, bottom, left, right)
    canvas.drawRect(Rect.fromLTWH(p, 0, w - 2 * p, p), borderPaint);
    canvas.drawRect(Rect.fromLTWH(p, h - p, w - 2 * p, p), borderPaint);
    canvas.drawRect(Rect.fromLTWH(0, p, p, h - 2 * p), borderPaint);
    canvas.drawRect(Rect.fromLTWH(w - p, p, p, h - 2 * p), borderPaint);

    // Corner notch pixels
    canvas.drawRect(Rect.fromLTWH(p, p, p, p), borderPaint);
    canvas.drawRect(Rect.fromLTWH(w - 2 * p, p, p, p), borderPaint);
    canvas.drawRect(Rect.fromLTWH(p, h - 2 * p, p, p), borderPaint);
    canvas.drawRect(Rect.fromLTWH(w - 2 * p, h - 2 * p, p, p), borderPaint);

    // Inner top & left bevel highlight
    canvas.drawRect(Rect.fromLTWH(2 * p, p, w - 4 * p, p * 0.8), hiPaint);
    canvas.drawRect(Rect.fromLTWH(p, 2 * p, p * 0.8, h - 4 * p), hiPaint);

    // Inner bottom & right bevel shade
    canvas.drawRect(
      Rect.fromLTWH(2 * p, h - p * 1.8, w - 4 * p, p * 0.8),
      shPaint,
    );
    canvas.drawRect(
      Rect.fromLTWH(w - p * 1.8, 2 * p, p * 0.8, h - 4 * p),
      shPaint,
    );
  }

  @override
  bool shouldRepaint(PixelBorderPainter oldDelegate) =>
      oldDelegate.borderColor != borderColor ||
      oldDelegate.highlightColor != highlightColor ||
      oldDelegate.shadeColor != shadeColor ||
      oldDelegate.pixelSize != pixelSize;
}
