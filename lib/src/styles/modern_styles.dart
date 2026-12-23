import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';

import '../clippers/diagonal_clipper.dart';
import '../painters/aurora_painter.dart';
import '../painters/cyberpunk_painter.dart';
import 'snackbar_style_config.dart';

/// 8 brand-new modern snackbar styles introduced in v2.0: brutalist,
/// cyberpunk, dynamicIsland, aurora, ribbon, timeline, spotlight, progressBar.
class ModernStyles {
  /// Style 25: Brutalist — neo-brutalist bold black border, hard solid offset
  /// shadow, punchy flat accent square, and geometric uppercase header.
  static Widget brutalist(SnackBarStyleConfig c) {
    final fg = c.onColor;
    final action = c.buildActionButton(
      foregroundColor: const Color(0xFF0A0A0A),
      backgroundColor: const Color(0xFFFDE047),
      borderColor: const Color(0xFF0A0A0A),
      radius: 4,
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
    );

    return Container(
      margin: const EdgeInsets.only(right: 5, bottom: 5),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: const Color(0xFF0A0A0A), width: 2.5),
        boxShadow: const [
          BoxShadow(
            color: Color(0xFF0A0A0A),
            offset: Offset(5, 5),
            blurRadius: 0,
          ),
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              width: 56,
              decoration: BoxDecoration(
                color: c.color,
                border: const Border(
                  right: BorderSide(color: Color(0xFF0A0A0A), width: 2.5),
                ),
                borderRadius: const BorderRadius.horizontal(
                  left: Radius.circular(3.5),
                ),
              ),
              child: Center(child: Icon(c.icon, color: fg, size: 26)),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 13,
                  vertical: 12,
                ),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            c.title.toUpperCase(),
                            style: c.resolveTitleStyle(
                              defaultColor: const Color(0xFF0A0A0A),
                              defaultSize: 13.5,
                              defaultWeight: FontWeight.w900,
                              letterSpacing: 0.9,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            c.message,
                            style: c.resolveMessageStyle(
                              defaultColor: const Color(0xFF262626),
                              defaultSize: 12.6,
                              defaultWeight: FontWeight.w500,
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                    if (action != null) ...[const SizedBox(width: 8), action],
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Style 26: Cyberpunk — chamfered sci-fi HUD frame with dual-tone glowing
  /// trim, corner reticle ticks, scanlines, and technical monospace header.
  static Widget cyberpunk(SnackBarStyleConfig c) {
    final primary = c.isLightColor ? const Color(0xFF22D3EE) : c.color;
    final secondary = c.shiftHsl(hueDelta: 150, lightnessDelta: 0.12);
    final action = c.buildActionButton(
      foregroundColor: const Color(0xFF090D16),
      backgroundColor: primary,
      radius: 2,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      fontSize: 10.5,
    );

    return ClipPath(
      clipper: const ChamferClipper(cut: 14),
      child: CustomPaint(
        foregroundPainter: CyberpunkPainter(
          accentColor: primary,
          secondaryColor: secondary,
          cutSize: 14,
        ),
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 13, 16, 13),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                const Color(0xFF090D16),
                Color.alphaBlend(
                  primary.withValues(alpha: 0.14),
                  const Color(0xFF0F172A),
                ),
              ],
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: primary.withValues(alpha: 0.14),
                  border: Border.all(color: primary, width: 1.5),
                ),
                child: Icon(c.icon, color: primary, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Container(width: 6, height: 6, color: primary),
                        const SizedBox(width: 6),
                        Expanded(
                          child: Text(
                            '// ${c.title.toUpperCase()}',
                            style: c.resolveTitleStyle(
                              defaultColor: primary,
                              defaultSize: 12,
                              defaultWeight: FontWeight.w800,
                              letterSpacing: 1.4,
                              fontFamily: 'monospace',
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      c.message,
                      style: c.resolveMessageStyle(
                        defaultColor: const Color(0xFFE2E8F0),
                        defaultSize: 12.2,
                        fontFamily: 'monospace',
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              if (action != null) ...[const SizedBox(width: 8), action],
            ],
          ),
        ),
      ),
    );
  }

  /// Style 27: Dynamic Island — Apple-inspired sleek pitch-black floating pill
  /// with glowing ring icon badge and subtle edge shimmer.
  static Widget dynamicIsland(SnackBarStyleConfig c) {
    final accent = c.isLightColor ? const Color(0xFFF8FAFC) : c.color;
    final action = c.buildActionButton(
      foregroundColor: accent,
      backgroundColor: accent.withValues(alpha: 0.18),
      radius: 999,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      fontSize: 11,
    );

    return Align(
      alignment: Alignment.center,
      heightFactor: 1,
      child: Container(
        constraints: const BoxConstraints(minWidth: 220, maxWidth: 420),
        padding: const EdgeInsets.fromLTRB(9, 8, 16, 8),
        decoration: BoxDecoration(
          color: const Color(0xFF050507),
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.14),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.48),
              blurRadius: 24,
              offset: const Offset(0, 10),
            ),
            BoxShadow(
              color: accent.withValues(alpha: 0.22),
              blurRadius: 18,
              spreadRadius: -4,
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: accent.withValues(alpha: 0.18),
                border: Border.all(
                  color: accent.withValues(alpha: 0.55),
                  width: 1.4,
                ),
              ),
              child: Icon(c.icon, color: accent, size: 18),
            ),
            const SizedBox(width: 11),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    c.title,
                    style: c.resolveTitleStyle(
                      defaultColor: Colors.white,
                      defaultSize: 12.8,
                      defaultWeight: FontWeight.w700,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    c.message,
                    style: c.resolveMessageStyle(
                      defaultColor: Colors.white.withValues(alpha: 0.68),
                      defaultSize: 11.6,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            if (action != null)
              action
            else
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _pulseBar(accent, 8),
                  const SizedBox(width: 2.5),
                  _pulseBar(accent, 14),
                  const SizedBox(width: 2.5),
                  _pulseBar(accent, 10),
                ],
              ),
          ],
        ),
      ),
    );
  }

  static Widget _pulseBar(Color color, double height) {
    return Container(
      width: 3,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(2),
      ),
    );
  }

  /// Style 28: Aurora — deep midnight mesh card with luminous aurora borealis
  /// glowing orbs, translucent glass sheen, and crisp white typography.
  static Widget aurora(SnackBarStyleConfig c) {
    final radius = c.borderRadius ?? 20.0;
    final p1 = c.isLightColor ? const Color(0xFF38BDF8) : c.color;
    final p2 = c.shiftHsl(hueDelta: 65, lightnessDelta: 0.08);
    final p3 = c.shiftHsl(hueDelta: -75, lightnessDelta: 0.06);
    final action = c.buildActionButton(
      foregroundColor: Colors.white,
      backgroundColor: Colors.white.withValues(alpha: 0.16),
      borderColor: Colors.white.withValues(alpha: 0.28),
      radius: 11,
    );
    final close = c.buildCloseButton(color: Colors.white);
    final progress = c.buildProgressBar(barColor: Colors.white);

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: p1.withValues(alpha: 0.30),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.32),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF0D1121),
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.20),
              width: 1.1,
            ),
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: CustomPaint(
                  painter: AuroraPainter(
                    primary: p1,
                    secondary: p2,
                    tertiary: p3,
                  ),
                ),
              ),
              Positioned.fill(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
                  child: const SizedBox.shrink(),
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 15,
                      vertical: 14,
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.14),
                            borderRadius: BorderRadius.circular(13),
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.32),
                            ),
                          ),
                          child: Icon(c.icon, color: Colors.white, size: 21),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                c.title,
                                style: c.resolveTitleStyle(
                                  defaultColor: Colors.white,
                                  defaultSize: 14.5,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                c.message,
                                style: c.resolveMessageStyle(
                                  defaultColor: Colors.white.withValues(
                                    alpha: 0.86,
                                  ),
                                  defaultSize: 12.8,
                                ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                        if (action != null) ...[
                          const SizedBox(width: 8),
                          action,
                        ],
                        ?close,
                      ],
                    ),
                  ),
                  ?progress,
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Style 29: Ribbon — crisp white editorial card crowned with a slanted
  /// accent corner ribbon tag and soft layered elevation.
  static Widget ribbon(SnackBarStyleConfig c) {
    final radius = c.borderRadius ?? 16.0;
    final accent = c.readableAccent;
    final ribbonColor = c.isLightColor ? const Color(0xFF334155) : c.color;
    final action = c.buildActionButton(
      foregroundColor: accent,
      backgroundColor: accent.withValues(alpha: 0.10),
      radius: 9,
    );
    final close = c.buildCloseButton(color: const Color(0xFF94A3B8));

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0F172A).withValues(alpha: 0.10),
            blurRadius: 20,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius - 1),
        child: Stack(
          children: [
            // Slanted ribbon corner flag
            Positioned(
              top: 10,
              right: -26,
              child: Transform.rotate(
                angle: 0.785,
                child: Container(
                  width: 92,
                  padding: const EdgeInsets.symmetric(vertical: 3),
                  color: ribbonColor,
                  alignment: Alignment.center,
                  child: Text(
                    c.type.name.toUpperCase(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 8.5,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.0,
                      decoration: TextDecoration.none,
                    ),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 14, 34, 14),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: ribbonColor.withValues(alpha: 0.12),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(c.icon, color: ribbonColor, size: 21),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          c.title,
                          style: c.resolveTitleStyle(
                            defaultColor: const Color(0xFF0F172A),
                            defaultSize: 14.5,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          c.message,
                          style: c.resolveMessageStyle(
                            defaultColor: const Color(0xFF64748B),
                            defaultSize: 12.6,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  if (action != null) ...[const SizedBox(width: 8), action],
                  ?close,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Style 30: Timeline — sleek activity-feed notification with vertical accent
  /// track, glowing status node, and optional timestamp pill.
  static Widget timeline(SnackBarStyleConfig c) {
    final radius = c.borderRadius ?? 16.0;
    final accent = c.readableAccent;
    final nodeColor = c.isLightColor ? const Color(0xFF334155) : c.color;
    final action = c.buildActionButton(
      foregroundColor: accent,
      backgroundColor: accent.withValues(alpha: 0.10),
      radius: 8,
    );
    final close = c.buildCloseButton(color: const Color(0xFF94A3B8));

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0F172A).withValues(alpha: 0.08),
            blurRadius: 18,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              width: 24,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Container(
                      width: 2,
                      color: nodeColor.withValues(alpha: 0.25),
                    ),
                  ),
                  Container(
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      color: nodeColor.withValues(alpha: 0.16),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Container(
                        width: 10,
                        height: 10,
                        decoration: BoxDecoration(
                          color: nodeColor,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: nodeColor.withValues(alpha: 0.55),
                              blurRadius: 6,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Container(
                      width: 2,
                      color: nodeColor.withValues(alpha: 0.25),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Icon(c.icon, size: 15, color: nodeColor),
                      const SizedBox(width: 5),
                      Expanded(
                        child: Text(
                          c.title,
                          style: c.resolveTitleStyle(
                            defaultColor: const Color(0xFF0F172A),
                            defaultSize: 13.8,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 7,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF1F5F9),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          c.timestamp ?? 'Just now',
                          style: const TextStyle(
                            color: Color(0xFF64748B),
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            decoration: TextDecoration.none,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 3),
                  Text(
                    c.message,
                    style: c.resolveMessageStyle(
                      defaultColor: const Color(0xFF64748B),
                      defaultSize: 12.6,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            if (action != null) ...[
              const SizedBox(width: 8),
              Center(child: action),
            ],
            if (close != null) Center(child: close),
          ],
        ),
      ),
    );
  }

  /// Style 31: Spotlight — executive dark slate toast with radial spotlight
  /// aura radiating behind the leading icon and crisp metallic hairline border.
  static Widget spotlight(SnackBarStyleConfig c) {
    final radius = c.borderRadius ?? 16.0;
    final beam = c.isLightColor ? const Color(0xFFE2E8F0) : c.color;
    final action = c.buildActionButton(
      foregroundColor: Colors.white,
      backgroundColor: beam.withValues(alpha: 0.22),
      borderColor: beam.withValues(alpha: 0.45),
      radius: 9,
    );
    final close = c.buildCloseButton(color: Colors.white);
    final progress = c.buildProgressBar(
      barColor: beam,
      trackColor: Colors.white.withValues(alpha: 0.08),
    );

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF111827),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.12),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.42),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius - 1),
        child: Stack(
          children: [
            Positioned(
              left: -38,
              top: -42,
              child: Container(
                width: 148,
                height: 148,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      beam.withValues(alpha: 0.48),
                      beam.withValues(alpha: 0.10),
                      beam.withValues(alpha: 0.0),
                    ],
                    stops: const [0.0, 0.55, 1.0],
                  ),
                ),
              ),
            ),
            Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 14,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: beam.withValues(alpha: 0.22),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: beam.withValues(alpha: 0.55),
                          ),
                        ),
                        child: Icon(c.icon, color: beam, size: 21),
                      ),
                      const SizedBox(width: 13),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              c.title,
                              style: c.resolveTitleStyle(
                                defaultColor: Colors.white,
                                defaultSize: 14.5,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              c.message,
                              style: c.resolveMessageStyle(
                                defaultColor: const Color(0xFF94A3B8),
                                defaultSize: 12.6,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      if (action != null) ...[const SizedBox(width: 8), action],
                      ?close,
                    ],
                  ),
                ),
                ?progress,
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// Style 32: Progress Bar — sleek modern toast with a prominent integrated
  /// animated countdown bar reflecting the remaining display duration.
  static Widget progressBar(SnackBarStyleConfig c) {
    final radius = c.borderRadius ?? 14.0;
    final barColor = c.isLightColor ? const Color(0xFF334155) : c.color;
    final action = c.buildActionButton(
      foregroundColor: barColor,
      backgroundColor: barColor.withValues(alpha: 0.12),
      radius: 9,
    );
    final close = c.buildCloseButton(color: const Color(0xFF64748B));
    final progress = c.buildProgressBar(
      barColor: barColor,
      trackColor: barColor.withValues(alpha: 0.15),
      height: 5,
      forceShow: true,
    );

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [
          BoxShadow(
            color: barColor.withValues(alpha: 0.14),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius - 1),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
              child: Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: barColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(11),
                    ),
                    child: Icon(c.icon, color: barColor, size: 21),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          c.title,
                          style: c.resolveTitleStyle(
                            defaultColor: const Color(0xFF0F172A),
                            defaultSize: 14.2,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 1.5),
                        Text(
                          c.message,
                          style: c.resolveMessageStyle(
                            defaultColor: const Color(0xFF475569),
                            defaultSize: 12.6,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  if (action != null) ...[const SizedBox(width: 8), action],
                  ?close,
                ],
              ),
            ),
            ?progress,
          ],
        ),
      ),
    );
  }
}
