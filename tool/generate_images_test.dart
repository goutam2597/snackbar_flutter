import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:snackbar_flutter/snackbar_flutter.dart';

Future<void> _loadRealFonts() async {
  const fontDir = r'C:\flutter\bin\cache\artifacts\material_fonts';
  final roboto = FontLoader('Roboto');
  for (final name in [
    'roboto-regular.ttf',
    'roboto-medium.ttf',
    'roboto-bold.ttf',
    'roboto-black.ttf',
  ]) {
    final file = File('$fontDir\\$name');
    if (file.existsSync()) {
      final bytes = file.readAsBytesSync();
      roboto.addFont(Future.value(ByteData.sublistView(bytes)));
    }
  }
  await roboto.load();

  final mono = FontLoader('monospace');
  for (final path in [
    r'C:\Windows\Fonts\consola.ttf',
    r'C:\Windows\Fonts\consolab.ttf',
  ]) {
    final file = File(path);
    if (file.existsSync()) {
      final bytes = file.readAsBytesSync();
      mono.addFont(Future.value(ByteData.sublistView(bytes)));
    }
  }
  await mono.load();

  final icons = FontLoader('MaterialIcons');
  final iconFile = File('$fontDir\\materialicons-regular.otf');
  if (iconFile.existsSync()) {
    final bytes = iconFile.readAsBytesSync();
    icons.addFont(Future.value(ByteData.sublistView(bytes)));
  }
  await icons.load();
}

Future<void> _captureWidget({
  required WidgetTester tester,
  required Widget child,
  required Size size,
  required String outputPath,
  double pixelRatio = 2.0,
}) async {
  final boundaryKey = GlobalKey();

  await tester.binding.setSurfaceSize(size);
  await tester.pumpWidget(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, fontFamily: 'Roboto'),
      home: Material(
        color: Colors.transparent,
        child: RepaintBoundary(
          key: boundaryKey,
          child: SizedBox(width: size.width, height: size.height, child: child),
        ),
      ),
    ),
  );
  await tester.pump(const Duration(milliseconds: 50));

  final boundary =
      boundaryKey.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  await tester.runAsync(() async {
    final ui.Image image = await boundary.toImage(pixelRatio: pixelRatio);
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    final file = File(outputPath);
    file.parent.createSync(recursive: true);
    await file.writeAsBytes(byteData!.buffer.asUint8List());
    image.dispose();
  });
}

class _CardSpec {
  final SnackBarStyle style;
  final SnackBarType type;
  final String title;
  final String message;
  final String label;
  final bool darkBg;
  final String? actionLabel;
  final bool showClose;

  const _CardSpec({
    required this.style,
    required this.type,
    required this.title,
    required this.message,
    required this.label,
    this.darkBg = false,
    this.actionLabel,
    this.showClose = false,
  });
}

Widget _buildSheet({
  required String heading,
  required String subtitle,
  required List<_CardSpec> items,
  bool darkSheet = false,
  double cellHeight = 165,
}) {
  final bg = darkSheet
      ? const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF060913), Color(0xFF0F172A), Color(0xFF17143A)],
        )
      : const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFF8FAFC), Color(0xFFEEF2FF)],
        );

  final titleCol = darkSheet ? Colors.white : const Color(0xFF0F172A);
  final subCol = darkSheet ? const Color(0xFF94A3B8) : const Color(0xFF475569);

  return Container(
    decoration: BoxDecoration(gradient: bg),
    padding: const EdgeInsets.all(28),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF6366F1), Color(0xFFEC4899)],
                ),
                borderRadius: BorderRadius.circular(999),
              ),
              child: const Text(
                'SNACKBAR FLUTTER v2.0',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.0,
                ),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              heading,
              style: TextStyle(
                color: titleCol,
                fontSize: 22,
                fontWeight: FontWeight.w800,
                letterSpacing: -0.4,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          subtitle,
          style: TextStyle(
            color: subCol,
            fontSize: 13,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 22),
        Expanded(
          child: GridView.builder(
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 22,
              mainAxisSpacing: 16,
              mainAxisExtent: cellHeight,
            ),
            itemCount: items.length,
            itemBuilder: (context, index) {
              final spec = items[index];
              final cardDark = darkSheet || spec.darkBg;
              return Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: cardDark
                      ? const Color(0xFF0F172A).withValues(alpha: 0.72)
                      : Colors.white,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: cardDark
                        ? Colors.white.withValues(alpha: 0.08)
                        : const Color(0xFFE2E8F0),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      spec.label,
                      style: TextStyle(
                        color: cardDark
                            ? const Color(0xFF94A3B8)
                            : const Color(0xFF64748B),
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 0.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    SnackBarView(
                      title: spec.title,
                      message: spec.message,
                      type: spec.type,
                      style: spec.style,
                      actionLabel: spec.actionLabel,
                      showCloseButton: spec.showClose,
                      progress: 0.72,
                      timestamp: 'now',
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    ),
  );
}

void main() {
  testWidgets('Generate README showcase PNGs', (WidgetTester tester) async {
    await tester.runAsync(_loadRealFonts);
    // 1. Hero Banner
    await _captureWidget(
      tester: tester,
      size: const Size(1200, 560),
      outputPath: 'screenshots/banner.png',
      child: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF050814), Color(0xFF0F172A), Color(0xFF1E1B4B)],
          ),
        ),
        padding: const EdgeInsets.all(42),
        child: Row(
          children: [
            Expanded(
              flex: 5,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF6366F1), Color(0xFFEC4899)],
                      ),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: const Text(
                      'v2.0.0  •  ZERO DEPENDENCIES',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.1,
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),
                  const Text(
                    'Snackbar\nFlutter',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 60,
                      fontWeight: FontWeight.w900,
                      height: 1.0,
                      letterSpacing: -1.8,
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    '36 redesigned & modern notification styles.\nNative single-line iOS & Material sizes.\n10 built-in themes. True glassmorphism.',
                    style: TextStyle(
                      color: Color(0xFFCBD5E1),
                      fontSize: 16,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Wrap(
                    spacing: 10,
                    runSpacing: 8,
                    children: [
                      _PillTag('36 Styles'),
                      _PillTag('10 Types'),
                      _PillTag('Native Sizes'),
                      _PillTag('BackdropFilter'),
                      _PillTag('SnackBarView'),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(width: 34),
            const Expanded(
              flex: 6,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SnackBarView(
                    title: 'Aurora Borealis',
                    message: 'Luminous northern lights mesh glow card.',
                    type: SnackBarType.primary,
                    style: SnackBarStyle.aurora,
                    actionLabel: 'VIEW',
                  ),
                  SizedBox(height: 14),
                  SnackBarView(
                    title: 'Dynamic Island',
                    message: 'Sync completed in 0.4s',
                    type: SnackBarType.success,
                    style: SnackBarStyle.dynamicIsland,
                  ),
                  SizedBox(height: 14),
                  SnackBarView(
                    title: 'CYBERPUNK HUD',
                    message: 'Neural link established. Latency 12ms.',
                    type: SnackBarType.error,
                    style: SnackBarStyle.cyberpunk,
                    actionLabel: 'SYNC',
                  ),
                  SizedBox(height: 14),
                  SnackBarView(
                    title: 'Neo-Brutalist',
                    message: 'Bold ink border with crisp offset shadow.',
                    type: SnackBarType.warning,
                    style: SnackBarStyle.brutalist,
                    actionLabel: 'UNDO',
                  ),
                  SizedBox(height: 14),
                  SnackBarView(
                    title: 'Liquid Glass',
                    message: 'Real BackdropFilter blur & specular sheen.',
                    type: SnackBarType.gradient,
                    style: SnackBarStyle.glass,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );

    // 2. Core 8
    await _captureWidget(
      tester: tester,
      size: const Size(1100, 900),
      outputPath: 'screenshots/styles_core.png',
      child: _buildSheet(
        heading: 'Core Styles (1–8)',
        subtitle:
            'Refined everyday notifications with smart contrast & action buttons',
        items: const [
          _CardSpec(
            style: SnackBarStyle.classic,
            type: SnackBarType.success,
            label: '1. CLASSIC',
            title: 'Payment Received',
            message: 'Invoice #1042 has been paid in full.',
            actionLabel: 'VIEW',
          ),
          _CardSpec(
            style: SnackBarStyle.frosted,
            type: SnackBarType.info,
            label: '2. FROSTED GLASS (BLUR)',
            title: 'Cloud Backup',
            message: '128 photos synced securely.',
            darkBg: true,
          ),
          _CardSpec(
            style: SnackBarStyle.minimal,
            type: SnackBarType.success,
            label: '3. MINIMAL',
            title: 'Saved to Drafts',
            message: 'Your article changes are up to date.',
            actionLabel: 'OPEN',
          ),
          _CardSpec(
            style: SnackBarStyle.gradient,
            type: SnackBarType.gradient,
            label: '4. GRADIENT',
            title: 'Pro Unlocked',
            message: 'Enjoy unlimited themes and exports.',
            actionLabel: 'EXPLORE',
          ),
          _CardSpec(
            style: SnackBarStyle.floating,
            type: SnackBarType.primary,
            label: '5. FLOATING',
            title: 'New Achievement',
            message: 'You reached a 30-day streak!',
          ),
          _CardSpec(
            style: SnackBarStyle.material,
            type: SnackBarType.success,
            label: '6. MATERIAL YOU (M3)',
            title: 'Update Installed',
            message: 'Running the latest build cleanly.',
            actionLabel: 'NOTES',
          ),
          _CardSpec(
            style: SnackBarStyle.ios,
            type: SnackBarType.info,
            label: '7. iOS NOTIFICATION',
            title: 'Messages',
            message: 'Alex: Are we still on for 5 PM?',
            darkBg: true,
          ),
          _CardSpec(
            style: SnackBarStyle.outlined,
            type: SnackBarType.warning,
            label: '8. OUTLINED',
            title: 'Low Storage',
            message: 'Less than 1.5 GB remaining on device.',
            actionLabel: 'CLEAN',
          ),
        ],
      ),
    );

    // 3. New Modern v2.0 (8)
    await _captureWidget(
      tester: tester,
      size: const Size(1100, 900),
      outputPath: 'screenshots/styles_modern.png',
      child: _buildSheet(
        heading: '8 Brand-New v2.0 Styles',
        subtitle:
            'Aurora, Dynamic Island, Cyberpunk, Brutalist, Spotlight, Progress Bar, Ribbon & Timeline',
        darkSheet: true,
        items: const [
          _CardSpec(
            style: SnackBarStyle.aurora,
            type: SnackBarType.primary,
            label: '25. AURORA (NEW)',
            title: 'Northern Lights',
            message: 'Smooth radial mesh orbs with crisp glass rim.',
            actionLabel: 'TRY',
          ),
          _CardSpec(
            style: SnackBarStyle.dynamicIsland,
            type: SnackBarType.success,
            label: '26. DYNAMIC ISLAND (NEW)',
            title: 'Connected',
            message: 'AirPods Pro • 96% battery',
          ),
          _CardSpec(
            style: SnackBarStyle.cyberpunk,
            type: SnackBarType.error,
            label: '27. CYBERPUNK (NEW)',
            title: 'ALERT 404',
            message: 'Unauthorized uplink blocked cleanly.',
            actionLabel: 'LOG',
          ),
          _CardSpec(
            style: SnackBarStyle.brutalist,
            type: SnackBarType.warning,
            label: '28. BRUTALIST (NEW)',
            title: 'Heads Up',
            message: 'Changes cannot be undone after export.',
            actionLabel: 'UNDO',
          ),
          _CardSpec(
            style: SnackBarStyle.spotlight,
            type: SnackBarType.info,
            label: '29. SPOTLIGHT (NEW)',
            title: 'Featured Drop',
            message: 'Dark executive toast with radial beam.',
            actionLabel: 'OPEN',
          ),
          _CardSpec(
            style: SnackBarStyle.progressBar,
            type: SnackBarType.success,
            label: '30. PROGRESS BAR (NEW)',
            title: 'Message Sent',
            message: 'Tap undo before the timer expires.',
            actionLabel: 'UNDO',
          ),
          _CardSpec(
            style: SnackBarStyle.ribbon,
            type: SnackBarType.primary,
            label: '31. RIBBON (NEW)',
            title: 'Limited Offer',
            message: 'Corner ribbon highlights alert type.',
          ),
          _CardSpec(
            style: SnackBarStyle.timeline,
            type: SnackBarType.info,
            label: '32. TIMELINE (NEW)',
            title: 'Deploy Finished',
            message: 'v2.0.0 is live across all regions.',
          ),
        ],
      ),
    );

    // 4. Effects 8
    await _captureWidget(
      tester: tester,
      size: const Size(1100, 900),
      outputPath: 'screenshots/styles_fx.png',
      child: _buildSheet(
        heading: 'Effect & Texture Styles',
        subtitle:
            'Neon bloom, Liquid Glass, Neumorphic, Pixel RPG, Grunge, Stripes, 3D & Halftone Dots',
        items: const [
          _CardSpec(
            style: SnackBarStyle.neon,
            type: SnackBarType.primary,
            label: 'NEON GLOW',
            title: 'Power Boost',
            message: 'Electric halo & glowing border.',
            darkBg: true,
          ),
          _CardSpec(
            style: SnackBarStyle.glass,
            type: SnackBarType.gradient,
            label: 'LIQUID GLASS',
            title: 'Prism Blur',
            message: 'Specular sheen & real BackdropFilter.',
            darkBg: true,
          ),
          _CardSpec(
            style: SnackBarStyle.neumorphic,
            type: SnackBarType.info,
            label: 'NEUMORPHIC',
            title: 'Soft Emboss',
            message: 'Opposing shadows & recessed icon well.',
          ),
          _CardSpec(
            style: SnackBarStyle.pixel,
            type: SnackBarType.success,
            label: 'PIXEL ART (8-BIT)',
            title: 'LEVEL UP!',
            message: '+150 XP earned from quest.',
          ),
          _CardSpec(
            style: SnackBarStyle.grunge,
            type: SnackBarType.error,
            label: 'GRUNGE',
            title: 'Critical Fault',
            message: 'Distressed ink grain & bold stamp.',
          ),
          _CardSpec(
            style: SnackBarStyle.stripe,
            type: SnackBarType.warning,
            label: 'STRIPED',
            title: 'Maintenance',
            message: 'Scheduled downtime at 02:00 UTC.',
          ),
          _CardSpec(
            style: SnackBarStyle.threeDimensional,
            type: SnackBarType.primary,
            label: '3D ARCADE BLOCK',
            title: 'Combo x4!',
            message: 'Extruded bottom lip & glossy edge.',
          ),
          _CardSpec(
            style: SnackBarStyle.dotted,
            type: SnackBarType.info,
            label: 'HALFTONE DOTTED',
            title: 'Digest Ready',
            message: 'Staggered dots fade left-to-right.',
          ),
        ],
      ),
    );

    // 5. Layout 8
    await _captureWidget(
      tester: tester,
      size: const Size(1100, 1120),
      outputPath: 'screenshots/styles_layout.png',
      child: _buildSheet(
        heading: 'Layout & Shape Styles',
        subtitle:
            'Compact, Pill, Icon Only, Card, Expanded, Banner, Bubble & Diagonal',
        cellHeight: 230,
        items: const [
          _CardSpec(
            style: SnackBarStyle.compact,
            type: SnackBarType.success,
            label: 'COMPACT (HUGGING)',
            title: 'Copied',
            message: 'Link copied to clipboard',
          ),
          _CardSpec(
            style: SnackBarStyle.pill,
            type: SnackBarType.primary,
            label: 'PILL CAPSULE (HUGGING)',
            title: 'Synced',
            message: 'All changes saved',
          ),
          _CardSpec(
            style: SnackBarStyle.iconOnly,
            type: SnackBarType.success,
            label: 'ICON ONLY',
            title: 'Done',
            message: 'Done',
          ),
          _CardSpec(
            style: SnackBarStyle.card,
            type: SnackBarType.info,
            label: 'CARD',
            title: 'Weekly Summary',
            message: 'You completed 14 tasks this week.',
            actionLabel: 'OPEN',
          ),
          _CardSpec(
            style: SnackBarStyle.expanded,
            type: SnackBarType.error,
            label: 'EXPANDED',
            title: 'Upload Failed',
            message: 'Connection timed out while uploading video.mp4.',
            actionLabel: 'RETRY',
          ),
          _CardSpec(
            style: SnackBarStyle.banner,
            type: SnackBarType.warning,
            label: 'FULL-WIDTH BANNER',
            title: 'Offline Mode',
            message: 'Changes will sync when back online.',
            actionLabel: 'RETRY',
          ),
          _CardSpec(
            style: SnackBarStyle.bubble,
            type: SnackBarType.primary,
            label: 'CHAT BUBBLE (BEZIER)',
            title: 'Support Bot',
            message: 'Hey! Need help setting this up?',
          ),
          _CardSpec(
            style: SnackBarStyle.diagonal,
            type: SnackBarType.gradient,
            label: 'DIAGONAL CUT',
            title: 'Flash Deal',
            message: 'Skewed frame with outer shadow.',
          ),
        ],
      ),
    );

    // 6. All 10 Built-in Types
    await _captureWidget(
      tester: tester,
      size: const Size(1100, 1090),
      outputPath: 'screenshots/types_showcase.png',
      child: _buildSheet(
        heading: '10 Built-in Types',
        subtitle:
            'Automatic color harmony, icons, and guaranteed text contrast (even on Light!)',
        items: const [
          _CardSpec(
            style: SnackBarStyle.classic,
            type: SnackBarType.success,
            label: 'SUCCESS',
            title: 'Success',
            message: 'Action completed successfully.',
          ),
          _CardSpec(
            style: SnackBarStyle.classic,
            type: SnackBarType.error,
            label: 'ERROR',
            title: 'Error',
            message: 'Something went wrong. Please retry.',
          ),
          _CardSpec(
            style: SnackBarStyle.classic,
            type: SnackBarType.warning,
            label: 'WARNING',
            title: 'Warning',
            message: 'Please review before continuing.',
          ),
          _CardSpec(
            style: SnackBarStyle.classic,
            type: SnackBarType.info,
            label: 'INFO',
            title: 'Info',
            message: 'A new update is available.',
          ),
          _CardSpec(
            style: SnackBarStyle.classic,
            type: SnackBarType.primary,
            label: 'PRIMARY',
            title: 'Notification',
            message: 'You have 3 unread mentions.',
          ),
          _CardSpec(
            style: SnackBarStyle.classic,
            type: SnackBarType.secondary,
            label: 'SECONDARY',
            title: 'Update',
            message: 'Background sync finished.',
          ),
          _CardSpec(
            style: SnackBarStyle.classic,
            type: SnackBarType.dark,
            label: 'DARK',
            title: 'Message',
            message: 'Night mode preference saved.',
          ),
          _CardSpec(
            style: SnackBarStyle.classic,
            type: SnackBarType.light,
            label: 'LIGHT (HIGH CONTRAST)',
            title: 'Note',
            message: 'Dark ink auto-selected for contrast!',
          ),
          _CardSpec(
            style: SnackBarStyle.gradient,
            type: SnackBarType.gradient,
            label: 'GRADIENT',
            title: 'Special',
            message: 'Vibrant multi-stop accent theme.',
          ),
          _CardSpec(
            style: SnackBarStyle.classic,
            type: SnackBarType.custom,
            label: 'CUSTOM',
            title: 'Custom',
            message: 'Pass any Color, IconData, or builder.',
          ),
        ],
      ),
    );
    // 7. Native Single-Line Styles (4)
    await _captureWidget(
      tester: tester,
      size: const Size(1100, 520),
      outputPath: 'screenshots/styles_native.png',
      child: _buildSheet(
        heading: 'Native Single-Line Styles (33–36)',
        subtitle:
            'Regular compact iOS & Material sizes for everyday production apps',
        cellHeight: 155,
        items: const [
          _CardSpec(
            style: SnackBarStyle.iosToast,
            type: SnackBarType.success,
            label: '33. iOS TOAST (SINGLE LINE)',
            title: 'Copied',
            message: 'Link copied to clipboard',
            actionLabel: 'Open',
          ),
          _CardSpec(
            style: SnackBarStyle.materialSingleLine,
            type: SnackBarType.info,
            label: '34. MATERIAL SINGLE LINE (48px)',
            title: 'Archived',
            message: 'Message archived',
            actionLabel: 'UNDO',
          ),
          _CardSpec(
            style: SnackBarStyle.nativeAlert,
            type: SnackBarType.warning,
            label: '35. NATIVE ALERT (44px)',
            title: 'Saved',
            message: 'Changes saved locally',
            actionLabel: 'View',
          ),
          _CardSpec(
            style: SnackBarStyle.slimLine,
            type: SnackBarType.success,
            label: '36. SLIM LINE (42px)',
            title: 'Synced',
            message: 'Synced 2 minutes ago',
            actionLabel: 'Details',
          ),
        ],
      ),
    );
  });
}

class _PillTag extends StatelessWidget {
  final String text;
  const _PillTag(this.text);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: Colors.white.withValues(alpha: 0.16)),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
