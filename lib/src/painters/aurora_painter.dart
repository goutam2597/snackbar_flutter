import 'package:material_ui/material_ui.dart';

/// Custom painter for soft ethereal aurora borealis radial mesh blobs.
class AuroraPainter extends CustomPainter {
  final Color primary;
  final Color secondary;
  final Color tertiary;

  const AuroraPainter({
    required this.primary,
    required this.secondary,
    required this.tertiary,
  });

  void _drawOrb(Canvas canvas, Offset center, double radius, Color color) {
    final paint = Paint()
      ..shader = RadialGradient(
        colors: [
          color.withValues(alpha: 0.62),
          color.withValues(alpha: 0.18),
          color.withValues(alpha: 0.0),
        ],
        stops: const [0.0, 0.55, 1.0],
      ).createShader(Rect.fromCircle(center: center, radius: radius));
    canvas.drawCircle(center, radius, paint);
  }

  @override
  void paint(Canvas canvas, Size size) {
    _drawOrb(
      canvas,
      Offset(size.width * 0.14, size.height * 0.2),
      size.width * 0.42,
      primary,
    );
    _drawOrb(
      canvas,
      Offset(size.width * 0.58, size.height * 0.92),
      size.width * 0.48,
      secondary,
    );
    _drawOrb(
      canvas,
      Offset(size.width * 0.92, size.height * 0.12),
      size.width * 0.38,
      tertiary,
    );
  }

  @override
  bool shouldRepaint(AuroraPainter oldDelegate) =>
      oldDelegate.primary != primary ||
      oldDelegate.secondary != secondary ||
      oldDelegate.tertiary != tertiary;
}
