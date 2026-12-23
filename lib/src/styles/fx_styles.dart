import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';

import '../painters/dot_pattern_painter.dart';
import '../painters/grunge_painter.dart';
import '../painters/pixel_border_painter.dart';
import '../painters/stripe_painter.dart';
import 'snackbar_style_config.dart';

/// Effect-rich snackbar styles: neon, neumorphic, grunge, stripe, pixel,
/// glass, threeDimensional, and dotted.
class FxStyles {
  /// Style 12: Neon — obsidian surface with electric glowing border, dual halo
  /// bloom, subtle inner gradient, and luminous typography.
  static Widget neon(SnackBarStyleConfig c) {
    final radius = c.borderRadius ?? 14.0;
    final glow = c.isLightColor ? const Color(0xFF38BDF8) : c.color;
    final action = c.buildActionButton(
      foregroundColor: glow,
      backgroundColor: glow.withValues(alpha: 0.14),
      borderColor: glow.withValues(alpha: 0.65),
      radius: 8,
    );
    final close = c.buildCloseButton(color: glow);
    final progress = c.buildProgressBar(
      barColor: glow,
      trackColor: glow.withValues(alpha: 0.16),
    );

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0A0D14),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: glow, width: 1.6),
        boxShadow: [
          BoxShadow(
            color: glow.withValues(alpha: 0.55),
            blurRadius: 16,
            spreadRadius: -1,
          ),
          BoxShadow(
            color: glow.withValues(alpha: 0.25),
            blurRadius: 32,
            spreadRadius: 2,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius - 1.5),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [glow.withValues(alpha: 0.22), const Color(0xFF0A0D14)],
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: glow.withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                        border: Border.all(color: glow.withValues(alpha: 0.6)),
                        boxShadow: [
                          BoxShadow(
                            color: glow.withValues(alpha: 0.55),
                            blurRadius: 12,
                          ),
                        ],
                      ),
                      child: Icon(c.icon, color: glow, size: 21),
                    ),
                    const SizedBox(width: 13),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            c.title.toUpperCase(),
                            style: c.resolveTitleStyle(
                              defaultColor: glow,
                              defaultSize: 13,
                              defaultWeight: FontWeight.w800,
                              letterSpacing: 1.1,
                              shadows: [
                                Shadow(color: glow, blurRadius: 12),
                                Shadow(
                                  color: glow.withValues(alpha: 0.7),
                                  blurRadius: 24,
                                ),
                              ],
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 2),
                          Text(
                            c.message,
                            style: c.resolveMessageStyle(
                              defaultColor: Colors.white.withValues(alpha: 0.9),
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
      ),
    );
  }

  /// Style 13: Neumorphic — authentic soft-UI embossed surface with opposing
  /// light/dark shadows and recessed circular icon well.
  static Widget neumorphic(SnackBarStyleConfig c) {
    final radius = c.borderRadius ?? 20.0;
    const base = Color(0xFFE6E9EF);
    final accent = c.readableAccent;
    final action = c.buildActionButton(
      foregroundColor: accent,
      backgroundColor: base,
      borderColor: Colors.white.withValues(alpha: 0.8),
      radius: 12,
    );
    final close = c.buildCloseButton(color: const Color(0xFF64748B));

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 13),
      decoration: BoxDecoration(
        color: base,
        borderRadius: BorderRadius.circular(radius),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFEEF1F6), Color(0xFFDCE1EA)],
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.white.withValues(alpha: 0.92),
            offset: const Offset(-6, -6),
            blurRadius: 12,
          ),
          BoxShadow(
            color: const Color(0xFFA3B1C6).withValues(alpha: 0.55),
            offset: const Offset(6, 6),
            blurRadius: 14,
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: base,
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFFD8DEE8), Color(0xFFF3F5F9)],
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFA3B1C6).withValues(alpha: 0.45),
                  offset: const Offset(-2, -2),
                  blurRadius: 5,
                ),
                const BoxShadow(
                  color: Colors.white,
                  offset: Offset(2, 2),
                  blurRadius: 5,
                ),
              ],
            ),
            child: Icon(c.icon, color: accent, size: 21),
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
                    defaultColor: accent,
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
    );
  }

  /// Style 17: Grunge — distressed textured stamp box with speckle grain,
  /// inner frame stroke, bold uppercase typography, and hard offset shadow.
  static Widget grunge(SnackBarStyleConfig c) {
    final fg = c.onColor;
    final darkBorder = c.isLightColor
        ? const Color(0xFF1E293B)
        : c.darken(0.32);
    final action = c.buildActionButton(
      foregroundColor: fg,
      backgroundColor: Colors.black.withValues(alpha: 0.22),
      borderColor: fg.withValues(alpha: 0.4),
      radius: 4,
    );
    final close = c.buildCloseButton(color: fg);

    return Container(
      decoration: BoxDecoration(
        color: c.darken(0.05),
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: darkBorder, width: 2.5),
        boxShadow: [
          BoxShadow(
            color: darkBorder.withValues(alpha: 0.72),
            offset: const Offset(4, 4),
            blurRadius: 0,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(2.5),
        child: Stack(
          children: [
            Positioned.fill(
              child: CustomPaint(
                painter: GrungePainter(
                  c.isLightColor ? const Color(0xFF0F172A) : Colors.black,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 13),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(7),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.18),
                      border: Border.all(
                        color: fg.withValues(alpha: 0.45),
                        width: 1.5,
                      ),
                    ),
                    child: Icon(c.icon, color: fg, size: 22),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          c.title.toUpperCase(),
                          style: c.resolveTitleStyle(
                            defaultColor: fg,
                            defaultSize: 13,
                            defaultWeight: FontWeight.w900,
                            letterSpacing: 1.8,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          c.message,
                          style: c.resolveMessageStyle(
                            defaultColor: c.onColorMuted,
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
                  ?close,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Style 19: Stripe — full-bleed clipped diagonal stripe pattern overlay.
  static Widget stripe(SnackBarStyleConfig c) {
    final radius = c.borderRadius ?? 14.0;
    final fg = c.onColor;
    final action = c.buildActionButton(foregroundColor: fg, radius: 9);
    final close = c.buildCloseButton(color: fg);

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: c.darken(0.24).withValues(alpha: 0.30),
            blurRadius: 16,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [c.color, c.darken(0.10)],
            ),
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: CustomPaint(
                  painter: StripePainter(
                    c.isLightColor
                        ? const Color(0xFF0F172A).withValues(alpha: 0.05)
                        : Colors.white.withValues(alpha: 0.10),
                    stripeWidth: 11,
                    gap: 15,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 13,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: c.isLightColor
                            ? const Color(0xFF0F172A).withValues(alpha: 0.10)
                            : Colors.white.withValues(alpha: 0.24),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(c.icon, color: fg, size: 21),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            c.title,
                            style: c.resolveTitleStyle(defaultColor: fg),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 1.5),
                          Text(
                            c.message,
                            style: c.resolveMessageStyle(
                              defaultColor: c.onColorMuted,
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
      ),
    );
  }

  /// Style 20: Pixel — authentic 8-bit retro RPG dialog box with stepped pixel
  /// corners, top/left highlight bevel, hard block shadow, and monospace font.
  static Widget pixel(SnackBarStyleConfig c) {
    final fg = c.onColor;
    final action = c.buildActionButton(
      foregroundColor: fg,
      backgroundColor: Colors.black.withValues(alpha: 0.22),
      borderColor: fg,
      radius: 0,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      fontSize: 10.5,
    );

    return Container(
      margin: const EdgeInsets.only(right: 4, bottom: 4),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0F172A).withValues(alpha: 0.85),
            offset: const Offset(4, 4),
            blurRadius: 0,
          ),
        ],
      ),
      child: CustomPaint(
        foregroundPainter: PixelBorderPainter(
          borderColor: const Color(0xFF0F172A),
          highlightColor: Colors.white.withValues(alpha: 0.38),
          shadeColor: Colors.black.withValues(alpha: 0.28),
          pixelSize: 4,
        ),
        child: Container(
          margin: const EdgeInsets.all(4),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
          color: c.color,
          child: Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.22),
                  border: Border.all(
                    color: fg.withValues(alpha: 0.75),
                    width: 2,
                  ),
                ),
                child: Icon(c.icon, color: fg, size: 19),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '> ${c.title.toUpperCase()}',
                      style: c.resolveTitleStyle(
                        defaultColor: fg,
                        defaultSize: 11.5,
                        defaultWeight: FontWeight.w900,
                        letterSpacing: 1.4,
                        fontFamily: 'monospace',
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      c.message,
                      style: c.resolveMessageStyle(
                        defaultColor: c.onColorMuted,
                        defaultSize: 11.5,
                        defaultWeight: FontWeight.w600,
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

  /// Style 21: Glass — liquid prism glassmorphism with real BackdropFilter blur,
  /// diagonal specular sheen band, and glowing orb icon.
  static Widget glass(SnackBarStyleConfig c) {
    final radius = c.borderRadius ?? 20.0;
    final tint = c.isLightColor ? const Color(0xFF64748B) : c.color;
    final action = c.buildActionButton(
      foregroundColor: Colors.white,
      backgroundColor: Colors.white.withValues(alpha: 0.16),
      borderColor: Colors.white.withValues(alpha: 0.36),
      radius: 11,
    );
    final close = c.buildCloseButton(color: Colors.white);
    final progress = c.buildProgressBar(barColor: Colors.white);

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: tint.withValues(alpha: 0.32),
            blurRadius: 28,
            offset: const Offset(0, 12),
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.22),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 22, sigmaY: 22),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white.withValues(alpha: 0.26),
                  tint.withValues(alpha: 0.22),
                  Colors.white.withValues(alpha: 0.08),
                ],
              ),
              borderRadius: BorderRadius.circular(radius),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.42),
                width: 1.3,
              ),
            ),
            child: Stack(
              children: [
                // Top diagonal specular glass sheen
                Positioned(
                  top: -24,
                  left: -10,
                  right: 60,
                  height: 44,
                  child: Transform.rotate(
                    angle: -0.06,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.white.withValues(alpha: 0.26),
                            Colors.white.withValues(alpha: 0.0),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        children: [
                          Container(
                            width: 42,
                            height: 42,
                            decoration: BoxDecoration(
                              gradient: RadialGradient(
                                colors: [
                                  tint.withValues(alpha: 0.85),
                                  tint.withValues(alpha: 0.35),
                                ],
                              ),
                              borderRadius: BorderRadius.circular(13),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.45),
                              ),
                            ),
                            child: Icon(c.icon, color: Colors.white, size: 22),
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
                                      alpha: 0.90,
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
      ),
    );
  }

  /// Style 22: 3D — crisp extruded tactile arcade block with clean bottom lip
  /// (no duplicated transparent widget hack!) and glossy top highlight.
  static Widget threeDimensional(SnackBarStyleConfig c) {
    final radius = c.borderRadius ?? 16.0;
    final fg = c.onColor;
    final lipColor = c.isLightColor ? const Color(0xFF94A3B8) : c.darken(0.24);
    final action = c.buildActionButton(foregroundColor: fg, radius: 9);
    final close = c.buildCloseButton(color: fg);

    return Container(
      padding: const EdgeInsets.only(bottom: 6),
      decoration: BoxDecoration(
        color: lipColor,
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.28),
            blurRadius: 14,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 13),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [c.lighten(0.08), c.color, c.darken(0.04)],
          ),
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(
            color: Colors.white.withValues(alpha: c.isLightColor ? 0.8 : 0.30),
            width: 1.4,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: c.isLightColor
                    ? const Color(0xFF0F172A).withValues(alpha: 0.08)
                    : Colors.white.withValues(alpha: 0.24),
                borderRadius: BorderRadius.circular(11),
                border: Border(
                  bottom: BorderSide(
                    color: Colors.black.withValues(alpha: 0.18),
                    width: 2.5,
                  ),
                ),
              ),
              child: Icon(c.icon, color: fg, size: 21),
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
                      defaultColor: fg,
                      defaultSize: 14.5,
                      defaultWeight: FontWeight.w800,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 1.5),
                  Text(
                    c.message,
                    style: c.resolveMessageStyle(
                      defaultColor: c.onColorMuted,
                      defaultSize: 12.8,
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
    );
  }

  /// Style 23: Dotted — clean full-bleed rounded container with staggered
  /// halftone polka dots fading left-to-right so text stays crisp.
  static Widget dotted(SnackBarStyleConfig c) {
    final radius = c.borderRadius ?? 16.0;
    final fg = c.onColor;
    final action = c.buildActionButton(foregroundColor: fg, radius: 10);
    final close = c.buildCloseButton(color: fg);

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: c.darken(0.22).withValues(alpha: 0.30),
            blurRadius: 16,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [c.darken(0.06), c.color],
            ),
            border: Border.all(
              color: c.isLightColor
                  ? const Color(0xFFCBD5E1)
                  : Colors.white.withValues(alpha: 0.22),
              width: 1.2,
            ),
            borderRadius: BorderRadius.circular(radius),
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: CustomPaint(
                  painter: DotPatternPainter(
                    c.isLightColor
                        ? const Color(0xFF0F172A).withValues(alpha: 0.12)
                        : Colors.white.withValues(alpha: 0.28),
                    spacing: 12,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 15,
                  vertical: 13,
                ),
                child: Row(
                  children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: c.isLightColor
                            ? const Color(0xFF0F172A).withValues(alpha: 0.08)
                            : Colors.white.withValues(alpha: 0.22),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(c.icon, color: fg, size: 21),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            c.title,
                            style: c.resolveTitleStyle(defaultColor: fg),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 1.5),
                          Text(
                            c.message,
                            style: c.resolveMessageStyle(
                              defaultColor: c.onColorMuted,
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
      ),
    );
  }
}
