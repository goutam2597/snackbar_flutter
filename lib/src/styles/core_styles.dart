import 'dart:ui' show ImageFilter;
import 'package:flutter/material.dart';
import 'snackbar_style_config.dart';

/// Core snackbar styles: classic, frosted, minimal, gradient, floating,
/// material, ios, and outlined.
class CoreStyles {
  /// Style 1: Classic — elevated solid card with subtle vertical sheen,
  /// soft inner rim, rounded icon badge, crisp hierarchy, and action pill.
  static Widget classic(SnackBarStyleConfig c) {
    final radius = c.borderRadius ?? 14.0;
    final fg = c.onColor;
    final action = c.buildActionButton(foregroundColor: fg, radius: 9);
    final close = c.buildCloseButton(color: fg);
    final progress = c.buildProgressBar(barColor: fg);

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [c.lighten(0.03), c.darken(0.06)],
        ),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: c.isLightColor
              ? const Color(0xFFCBD5E1)
              : Colors.white.withValues(alpha: 0.16),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: c.darken(0.2).withValues(alpha: 0.30),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.10),
            blurRadius: 4,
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
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: c.isLightColor
                          ? const Color(0xFF0F172A).withValues(alpha: 0.08)
                          : Colors.white.withValues(alpha: 0.20),
                      borderRadius: BorderRadius.circular(11),
                      border: Border.all(
                        color: c.isLightColor
                            ? const Color(0xFF0F172A).withValues(alpha: 0.06)
                            : Colors.white.withValues(alpha: 0.22),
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
                          c.title,
                          style: c.resolveTitleStyle(defaultColor: fg),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          c.message,
                          style: c.resolveMessageStyle(
                            defaultColor: c.onColorMuted,
                          ),
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  if (action != null) ...[const SizedBox(width: 8), action],
                  if (close != null) ...[const SizedBox(width: 2), close],
                ],
              ),
            ),
            ?progress,
          ],
        ),
      ),
    );
  }

  /// Style 2: Frosted — true BackdropFilter blur glassmorphism with tinted
  /// translucent surface and crisp specular border.
  static Widget frosted(SnackBarStyleConfig c) {
    final radius = c.borderRadius ?? 18.0;
    final fg = c.isLightColor ? const Color(0xFF0F172A) : Colors.white;
    final muted = c.isLightColor
        ? const Color(0xFF334155)
        : Colors.white.withValues(alpha: 0.88);
    final action = c.buildActionButton(
      foregroundColor: fg,
      backgroundColor: Colors.white.withValues(
        alpha: c.isLightColor ? 0.55 : 0.22,
      ),
      borderColor: Colors.white.withValues(alpha: 0.35),
      radius: 10,
    );
    final close = c.buildCloseButton(color: fg);
    final progress = c.buildProgressBar(barColor: fg);

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: c.color.withValues(alpha: 0.26),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  c.color.withValues(alpha: c.isLightColor ? 0.68 : 0.42),
                  c
                      .darken(0.10)
                      .withValues(alpha: c.isLightColor ? 0.54 : 0.28),
                ],
              ),
              borderRadius: BorderRadius.circular(radius),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.40),
                width: 1.2,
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
                          color: Colors.white.withValues(alpha: 0.24),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.42),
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
                              c.title,
                              style: c.resolveTitleStyle(
                                defaultColor: fg,
                                defaultSize: 14.5,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2),
                            Text(
                              c.message,
                              style: c.resolveMessageStyle(defaultColor: muted),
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
      ),
    );
  }

  /// Style 3: Minimal — ultra-clean editorial white card with rounded left
  /// accent pill, soft tinted icon dot, and crisp slate typography.
  static Widget minimal(SnackBarStyleConfig c) {
    final radius = c.borderRadius ?? 12.0;
    final accent = c.readableAccent;
    final action = c.buildActionButton(
      foregroundColor: accent,
      backgroundColor: accent.withValues(alpha: 0.10),
      radius: 8,
    );
    final close = c.buildCloseButton(color: const Color(0xFF64748B));
    final progress = c.buildProgressBar(
      barColor: accent,
      trackColor: accent.withValues(alpha: 0.12),
    );

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: const Color(0xFFE2E8F0), width: 1),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0F172A).withValues(alpha: 0.08),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
          BoxShadow(
            color: const Color(0xFF0F172A).withValues(alpha: 0.03),
            blurRadius: 3,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius - 1),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    width: 4.5,
                    color: c.isLightColor ? accent : c.color,
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 34,
                            height: 34,
                            decoration: BoxDecoration(
                              color: accent.withValues(alpha: 0.10),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(c.icon, color: accent, size: 19),
                          ),
                          const SizedBox(width: 11),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  c.title,
                                  style: c.resolveTitleStyle(
                                    defaultColor: const Color(0xFF0F172A),
                                    defaultSize: 14,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 1.5),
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
                            action,
                          ],
                          ?close,
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            ?progress,
          ],
        ),
      ),
    );
  }

  /// Style 4: Gradient — harmonious multi-stop HSL gradient with ambient
  /// radial highlight orb and luminous frosted icon badge.
  static Widget gradient(SnackBarStyleConfig c) {
    final radius = c.borderRadius ?? 16.0;
    final fg = c.onColor;
    final action = c.buildActionButton(foregroundColor: fg, radius: 10);
    final close = c.buildCloseButton(color: fg);
    final progress = c.buildProgressBar(barColor: fg);

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: c.gradientColors.last.withValues(alpha: 0.42),
            blurRadius: 20,
            offset: const Offset(0, 10),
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
              colors: c.gradientColors,
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                top: -28,
                right: -18,
                child: Container(
                  width: 96,
                  height: 96,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        Colors.white.withValues(alpha: 0.28),
                        Colors.white.withValues(alpha: 0.0),
                      ],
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
                          width: 42,
                          height: 42,
                          decoration: BoxDecoration(
                            color: c.isLightColor
                                ? const Color(
                                    0xFF0F172A,
                                  ).withValues(alpha: 0.08)
                                : Colors.white.withValues(alpha: 0.24),
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Colors.white.withValues(alpha: 0.32),
                              width: 1.2,
                            ),
                          ),
                          child: Icon(c.icon, color: fg, size: 22),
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
                                  defaultColor: fg,
                                  defaultSize: 15,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 2),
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

  /// Style 5: Floating — dramatic elevated rounded card with dual colored +
  /// ambient drop shadows and buoyant icon pill.
  static Widget floating(SnackBarStyleConfig c) {
    final radius = c.borderRadius ?? 22.0;
    final fg = c.onColor;
    final action = c.buildActionButton(foregroundColor: fg, radius: 14);
    final close = c.buildCloseButton(color: fg);
    final progress = c.buildProgressBar(barColor: fg);

    return Container(
      decoration: BoxDecoration(
        color: c.color,
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: c.color.withValues(alpha: c.isLightColor ? 0.35 : 0.45),
            blurRadius: 26,
            spreadRadius: -2,
            offset: const Offset(0, 14),
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.14),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(
                children: [
                  Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: c.isLightColor
                          ? const Color(0xFF0F172A).withValues(alpha: 0.08)
                          : Colors.white.withValues(alpha: 0.22),
                      borderRadius: BorderRadius.circular(14),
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
                          c.title,
                          style: c.resolveTitleStyle(
                            defaultColor: fg,
                            defaultSize: 13.8,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 1),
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
            ?progress,
          ],
        ),
      ),
    );
  }

  /// Style 6: Material You (M3 Expressive) — soft tonal container, squircle
  /// filled icon badge, crisp tonal typography, and stadium action chip.
  static Widget material(SnackBarStyleConfig c) {
    final radius = c.borderRadius ?? 26.0;
    final accent = c.readableAccent;
    final surface = c.isLightColor
        ? const Color(0xFFF1F5F9)
        : Color.alphaBlend(c.color.withValues(alpha: 0.14), Colors.white);
    final action = c.buildActionButton(
      foregroundColor: c.isLightColor ? Colors.white : c.onColor,
      backgroundColor: accent,
      radius: 20,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
    );
    final close = c.buildCloseButton(color: accent);
    final progress = c.buildProgressBar(
      barColor: accent,
      trackColor: accent.withValues(alpha: 0.14),
    );

    return Container(
      decoration: BoxDecoration(
        color: surface,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: accent.withValues(alpha: 0.22), width: 1),
        boxShadow: [
          BoxShadow(
            color: accent.withValues(alpha: 0.12),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius - 1),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: c.isLightColor ? accent : c.color,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(
                      c.icon,
                      color: c.isLightColor ? Colors.white : c.onColor,
                      size: 22,
                    ),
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
                            defaultColor: c.darken(0.28),
                            defaultSize: 14.5,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          c.message,
                          style: c.resolveMessageStyle(
                            defaultColor: const Color(0xFF334155),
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

  /// Style 7: iOS — crisp Apple notification banner with subtle frosted blur,
  /// rounded-square app icon badge, "now" timestamp, and deep soft shadow.
  static Widget ios(SnackBarStyleConfig c) {
    final radius = c.borderRadius ?? 20.0;
    final badgeColor = c.isLightColor ? const Color(0xFF334155) : c.color;
    final action = c.buildActionButton(
      foregroundColor: badgeColor,
      backgroundColor: badgeColor.withValues(alpha: 0.12),
      radius: 10,
    );
    final close = c.buildCloseButton(color: const Color(0xFF64748B));
    final progress = c.buildProgressBar(
      barColor: badgeColor,
      trackColor: const Color(0xFFE2E8F0),
    );

    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.16),
            blurRadius: 28,
            spreadRadius: -4,
            offset: const Offset(0, 12),
          ),
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.90),
              borderRadius: BorderRadius.circular(radius),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.75),
                width: 1,
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 13,
                    vertical: 12,
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              badgeColor,
                              c.isLightColor
                                  ? const Color(0xFF1E293B)
                                  : c.darken(0.10),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(c.icon, color: Colors.white, size: 22),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    c.title,
                                    style: c.resolveTitleStyle(
                                      defaultColor: const Color(0xFF0F172A),
                                      defaultSize: 14,
                                      defaultWeight: FontWeight.w600,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  c.timestamp ?? 'now',
                                  style: const TextStyle(
                                    color: Color(0xFF94A3B8),
                                    fontSize: 11,
                                    fontWeight: FontWeight.w500,
                                    decoration: TextDecoration.none,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 2),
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
        ),
      ),
    );
  }

  /// Style 8: Outlined — crisp hollow white card with subtle 4% tinted fill,
  /// refined 1.75px accent border, and double-ring icon badge.
  static Widget outlined(SnackBarStyleConfig c) {
    final radius = c.borderRadius ?? 14.0;
    final accent = c.readableAccent;
    final borderCol = c.isLightColor ? const Color(0xFF94A3B8) : c.color;
    final action = c.buildActionButton(
      foregroundColor: accent,
      backgroundColor: Colors.transparent,
      borderColor: borderCol.withValues(alpha: 0.7),
      radius: 9,
    );
    final close = c.buildCloseButton(color: accent);
    final progress = c.buildProgressBar(
      barColor: borderCol,
      trackColor: borderCol.withValues(alpha: 0.12),
    );

    return Container(
      decoration: BoxDecoration(
        color: Color.alphaBlend(
          borderCol.withValues(alpha: 0.045),
          Colors.white,
        ),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: borderCol, width: 1.75),
        boxShadow: [
          BoxShadow(
            color: borderCol.withValues(alpha: 0.12),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius - 1.75),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: borderCol.withValues(alpha: 0.09),
                      borderRadius: BorderRadius.circular(11),
                      border: Border.all(
                        color: borderCol.withValues(alpha: 0.30),
                        width: 1,
                      ),
                    ),
                    child: Icon(c.icon, color: accent, size: 20),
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
                            defaultColor: accent,
                            defaultSize: 14,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 1.5),
                        Text(
                          c.message,
                          style: c.resolveMessageStyle(
                            defaultColor: const Color(0xFF334155),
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
