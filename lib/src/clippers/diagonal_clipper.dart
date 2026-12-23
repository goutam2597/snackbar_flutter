import 'package:material_ui/material_ui.dart';

/// Custom clipper for sleek angled diagonal edges.
class DiagonalClipper extends CustomClipper<Path> {
  final double slant;

  const DiagonalClipper({this.slant = 14});

  @override
  Path getClip(Size size) {
    return Path()
      ..moveTo(slant, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width - slant, size.height)
      ..lineTo(0, size.height)
      ..close();
  }

  @override
  bool shouldReclip(DiagonalClipper oldClipper) => oldClipper.slant != slant;
}

/// Custom clipper for chamfered sci-fi HUD corners (top-left & bottom-right).
class ChamferClipper extends CustomClipper<Path> {
  final double cut;

  const ChamferClipper({this.cut = 14});

  @override
  Path getClip(Size size) {
    return Path()
      ..moveTo(cut, 0)
      ..lineTo(size.width, 0)
      ..lineTo(size.width, size.height - cut)
      ..lineTo(size.width - cut, size.height)
      ..lineTo(0, size.height)
      ..lineTo(0, cut)
      ..close();
  }

  @override
  bool shouldReclip(ChamferClipper oldClipper) => oldClipper.cut != cut;
}

/// Custom painter that renders a smooth outer drop shadow following [DiagonalClipper].
class DiagonalShadowPainter extends CustomPainter {
  final double slant;
  final Color color;

  const DiagonalShadowPainter({
    this.slant = 14,
    this.color = const Color(0x40000000),
  });

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(slant, 6)
      ..lineTo(size.width, 6)
      ..lineTo(size.width - slant, size.height + 6)
      ..lineTo(0, size.height + 6)
      ..close();
    final paint = Paint()
      ..color = color
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(DiagonalShadowPainter oldDelegate) =>
      oldDelegate.slant != slant || oldDelegate.color != color;
}
