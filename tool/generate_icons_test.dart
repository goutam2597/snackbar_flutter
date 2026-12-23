import 'dart:io';
import 'dart:ui' as ui;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

Future<void> _renderIcon({
  required int size,
  required String outputPath,
  bool maskable = false,
}) async {
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder);
  final s = size.toDouble();

  // Base background (full bleed for maskable, rounded squircle otherwise)
  final bgPaint = Paint()..color = const Color(0xFF0F172A);
  if (maskable) {
    canvas.drawRect(Rect.fromLTWH(0, 0, s, s), bgPaint);
  } else {
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, s, s),
        Radius.circular(s * 0.22),
      ),
      bgPaint,
    );
    // Subtle inner rim
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(s * 0.015, s * 0.015, s * 0.97, s * 0.97),
        Radius.circular(s * 0.21),
      ),
      Paint()
        ..color = Colors.white.withValues(alpha: 0.10)
        ..style = PaintingStyle.stroke
        ..strokeWidth = (s * 0.018).clamp(1.0, 8.0),
    );
  }

  // Scale glyph inside maskable safe zone (68%) vs standard (84%)
  final scale = maskable ? 0.72 : 1.0;
  canvas.save();
  canvas.translate(s / 2, s / 2);
  canvas.scale(scale);
  canvas.translate(-s / 2, -s / 2);

  // Subtle back stacked card (signals multiple snackbar styles)
  canvas.drawRRect(
    RRect.fromRectAndRadius(
      Rect.fromLTWH(s * 0.22, s * 0.28, s * 0.56, s * 0.16),
      Radius.circular(s * 0.055),
    ),
    Paint()..color = Colors.white.withValues(alpha: 0.22),
  );

  // Main crisp foreground snackbar pill
  final pillRect = RRect.fromRectAndRadius(
    Rect.fromLTWH(s * 0.14, s * 0.42, s * 0.72, s * 0.28),
    Radius.circular(s * 0.08),
  );
  canvas.drawRRect(pillRect, Paint()..color = const Color(0xFFFFFFFF));

  // Emerald status circle
  final dotCenter = Offset(s * 0.285, s * 0.56);
  final dotRadius = s * 0.078;
  canvas.drawCircle(
    dotCenter,
    dotRadius,
    Paint()..color = const Color(0xFF10B981),
  );

  // Crisp white checkmark inside circle
  final checkPath = Path()
    ..moveTo(dotCenter.dx - dotRadius * 0.42, dotCenter.dy + dotRadius * 0.02)
    ..lineTo(dotCenter.dx - dotRadius * 0.10, dotCenter.dy + dotRadius * 0.34)
    ..lineTo(dotCenter.dx + dotRadius * 0.46, dotCenter.dy - dotRadius * 0.28);
  canvas.drawPath(
    checkPath,
    Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = (s * 0.028).clamp(1.2, 16.0)
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round,
  );

  // Minimal message line bars
  canvas.drawRRect(
    RRect.fromRectAndRadius(
      Rect.fromLTWH(s * 0.42, s * 0.495, s * 0.33, s * 0.052),
      Radius.circular(s * 0.026),
    ),
    Paint()..color = const Color(0xFF0F172A),
  );
  canvas.drawRRect(
    RRect.fromRectAndRadius(
      Rect.fromLTWH(s * 0.42, s * 0.585, s * 0.22, s * 0.042),
      Radius.circular(s * 0.021),
    ),
    Paint()..color = const Color(0xFF94A3B8),
  );

  canvas.restore();

  final picture = recorder.endRecording();
  final image = await picture.toImage(size, size);
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  final file = File(outputPath);
  file.parent.createSync(recursive: true);
  await file.writeAsBytes(bytes!.buffer.asUint8List());
  image.dispose();
}

void main() {
  testWidgets('Generate Android and Web app icons', (tester) async {
    await tester.runAsync(() async {
      const targets = [
        (
          48,
          'example/android/app/src/main/res/mipmap-mdpi/ic_launcher.png',
          false,
        ),
        (
          72,
          'example/android/app/src/main/res/mipmap-hdpi/ic_launcher.png',
          false,
        ),
        (
          96,
          'example/android/app/src/main/res/mipmap-xhdpi/ic_launcher.png',
          false,
        ),
        (
          144,
          'example/android/app/src/main/res/mipmap-xxhdpi/ic_launcher.png',
          false,
        ),
        (
          192,
          'example/android/app/src/main/res/mipmap-xxxhdpi/ic_launcher.png',
          false,
        ),
        (32, 'example/web/favicon.png', false),
        (192, 'example/web/icons/Icon-192.png', false),
        (512, 'example/web/icons/Icon-512.png', false),
        (192, 'example/web/icons/Icon-maskable-192.png', true),
        (512, 'example/web/icons/Icon-maskable-512.png', true),
      ];
      for (final t in targets) {
        await _renderIcon(size: t.$1, outputPath: t.$2, maskable: t.$3);
      }
    });
  });
}
