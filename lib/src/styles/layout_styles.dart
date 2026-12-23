import 'package:material_ui/material_ui.dart';

import '../clippers/diagonal_clipper.dart';
import '../painters/bubble_tail_painter.dart';
import 'snackbar_style_config.dart';

/// Layout-focused snackbar styles: compact, expanded, iconOnly, card, pill,
/// banner, bubble, and diagonal.
class LayoutStyles {
  /// Style 9: Compact — sleek single-line toast chip that hugs its content.
  static Widget compact(SnackBarStyleConfig c) {
    final radius = c.borderRadius ?? 12.0;
    final fg = c.onColor;
    final action = c.buildActionButton(
      foregroundColor: fg,
      radius: 8,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      fontSize: 11,
    );

    return Align(
      alignment: Alignment.center,
      heightFactor: 1,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: c.isLightColor
              ? const Color(0xFFF8FAFC)
              : const Color(0xFF0F172A),
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(
            color: c.isLightColor
                ? const Color(0xFFCBD5E1)
                : c.color.withValues(alpha: 0.45),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.22),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: c.isLightColor ? const Color(0xFF334155) : c.color,
                borderRadius: BorderRadius.circular(7),
              ),
              child: Icon(c.icon, color: Colors.white, size: 14),
            ),
            const SizedBox(width: 9),
            Flexible(
              child: Text(
                c.message,
                style: c.resolveMessageStyle(
                  defaultColor: c.isLightColor
                      ? const Color(0xFF0F172A)
                      : Colors.white,
                  defaultSize: 13,
                  defaultWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (action != null) ...[const SizedBox(width: 10), action],
          ],
        ),
      ),
    );
  }

  /// Style 10: Expanded — structured executive card with icon header,
  /// optional timestamp/close, crisp body text, and full footer action bar.
  static Widget expanded(SnackBarStyleConfig c) {
    final radius = c.borderRadius ?? 18.0;
    final accent = c.readableAccent;
    final fg = c.onColor;
    final close = c.buildCloseButton(color: fg);
    final progress = c.buildProgressBar(barColor: fg);

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [c.color, c.darken(0.10)],
        ),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(
          color: c.isLightColor
              ? const Color(0xFFCBD5E1)
              : Colors.white.withValues(alpha: 0.16),
        ),
        boxShadow: [
          BoxShadow(
            color: c.darken(0.25).withValues(alpha: 0.34),
            blurRadius: 22,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius - 1),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 15, 14, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: c.isLightColor
                              ? accent.withValues(alpha: 0.10)
                              : Colors.white.withValues(alpha: 0.22),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Icon(c.icon, color: fg, size: 20),
                      ),
                      const SizedBox(width: 11),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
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
                            if (c.timestamp != null)
                              Text(
                                c.timestamp!,
                                style: TextStyle(
                                  color: c.onColorMuted,
                                  fontSize: 11,
                                  decoration: TextDecoration.none,
                                ),
                              ),
                          ],
                        ),
                      ),
                      ?close,
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    c.message,
                    style: c.resolveMessageStyle(
                      defaultColor: c.onColorMuted,
                      defaultSize: 13.2,
                      height: 1.4,
                    ),
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            if (c.actionLabel != null)
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: c.isLightColor
                      ? const Color(0xFF0F172A).withValues(alpha: 0.04)
                      : Colors.black.withValues(alpha: 0.14),
                  border: Border(
                    top: BorderSide(
                      color: c.isLightColor
                          ? const Color(0xFF0F172A).withValues(alpha: 0.08)
                          : Colors.white.withValues(alpha: 0.14),
                    ),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: c.onActionPressed,
                        borderRadius: BorderRadius.circular(9),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            color: c.isLightColor ? accent : Colors.white,
                            borderRadius: BorderRadius.circular(9),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (c.showCountdown) ...[
                                c.buildCountdownBadge(
                                  color: c.isLightColor
                                      ? Colors.white
                                      : c.darken(0.14),
                                  size: 18,
                                  strokeWidth: 1.8,
                                )!,
                                const SizedBox(width: 6),
                              ],
                              Text(
                                c.actionLabel!,
                                style: TextStyle(
                                  color: c.isLightColor
                                      ? Colors.white
                                      : c.darken(0.14),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.4,
                                  decoration: TextDecoration.none,
                                ),
                              ),
                            ],
                          ),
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

  /// Style 11: Icon Only — centered glowing circular status badge with
  /// concentric halo rings.
  static Widget iconOnly(SnackBarStyleConfig c) {
    final fg = c.onColor;
    return Align(
      alignment: Alignment.center,
      heightFactor: 1,
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: c.color.withValues(alpha: 0.22),
          border: Border.all(
            color: c.color.withValues(alpha: 0.40),
            width: 1.5,
          ),
          boxShadow: [
            BoxShadow(
              color: c.color.withValues(alpha: 0.48),
              blurRadius: 24,
              spreadRadius: 2,
            ),
          ],
        ),
        child: Container(
          width: 56,
          height: 56,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [c.lighten(0.08), c.darken(0.08)],
            ),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.35),
              width: 1.5,
            ),
          ),
          child: Icon(c.icon, color: fg, size: 28),
        ),
      ),
    );
  }

  /// Style 14: Card — refined elevated white surface with accent corner dot,
  /// soft rounded icon tile, dark slate typography, and subtle footer progress.
  static Widget card(SnackBarStyleConfig c) {
    final radius = c.borderRadius ?? 18.0;
    final accent = c.readableAccent;
    final action = c.buildActionButton(
      foregroundColor: accent,
      backgroundColor: accent.withValues(alpha: 0.10),
      radius: 10,
    );
    final close = c.buildCloseButton(color: const Color(0xFF94A3B8));
    final progress = c.buildProgressBar(
      barColor: accent,
      trackColor: const Color(0xFFF1F5F9),
    );

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: const Color(0xFFF1F5F9)),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0F172A).withValues(alpha: 0.10),
            blurRadius: 24,
            offset: const Offset(0, 12),
          ),
          BoxShadow(
            color: accent.withValues(alpha: 0.08),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Stack(
          children: [
            Positioned(
              top: -26,
              left: -20,
              child: Container(
                width: 82,
                height: 82,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: accent.withValues(alpha: 0.07),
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
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          color: accent.withValues(alpha: 0.11),
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: Icon(c.icon, color: accent, size: 23),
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
                                defaultColor: const Color(0xFF0F172A),
                                defaultSize: 14.5,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 2.5),
                            Text(
                              c.message,
                              style: c.resolveMessageStyle(
                                defaultColor: const Color(0xFF64748B),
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
          ],
        ),
      ),
    );
  }

  /// Style 15: Pill — sleek capsule pill hugging its content with subtle gradient
  /// sheen and circular icon badge.
  static Widget pill(SnackBarStyleConfig c) {
    final fg = c.onColor;
    final action = c.buildActionButton(
      foregroundColor: fg,
      radius: 20,
      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
      fontSize: 11,
    );

    return Align(
      alignment: Alignment.center,
      heightFactor: 1,
      child: Container(
        padding: const EdgeInsets.fromLTRB(7, 7, 16, 7),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [c.lighten(0.05), c.darken(0.06)],
          ),
          borderRadius: BorderRadius.circular(999),
          border: Border.all(
            color: c.isLightColor
                ? const Color(0xFFCBD5E1)
                : Colors.white.withValues(alpha: 0.24),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: c.color.withValues(alpha: c.isLightColor ? 0.25 : 0.42),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                color: c.isLightColor
                    ? const Color(0xFF0F172A).withValues(alpha: 0.10)
                    : Colors.white.withValues(alpha: 0.25),
                shape: BoxShape.circle,
              ),
              child: Icon(c.icon, color: fg, size: 17),
            ),
            const SizedBox(width: 10),
            Flexible(
              child: Text(
                c.message,
                style: c.resolveMessageStyle(
                  defaultColor: fg,
                  defaultSize: 13.2,
                  defaultWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            if (action != null) ...[const SizedBox(width: 10), action],
          ],
        ),
      ),
    );
  }

  /// Style 16: Banner — bold full-width edge-to-edge alert strip.
  static Widget banner(SnackBarStyleConfig c) {
    final fg = c.onColor;
    final action = c.buildActionButton(
      foregroundColor: fg,
      backgroundColor: c.isLightColor
          ? const Color(0xFF0F172A).withValues(alpha: 0.08)
          : Colors.white.withValues(alpha: 0.18),
      borderColor: fg.withValues(alpha: 0.28),
      radius: 8,
    );
    final close = c.buildCloseButton(color: fg);
    final progress = c.buildProgressBar(barColor: fg, height: 3);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [c.darken(0.06), c.color, c.lighten(0.02)],
        ),
        border: Border(
          top: BorderSide(color: fg.withValues(alpha: 0.16), width: 1),
          bottom: BorderSide(
            color: Colors.black.withValues(alpha: 0.18),
            width: 1,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.18),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
            child: Row(
              children: [
                Icon(c.icon, color: fg, size: 22),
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
                          defaultSize: 11.5,
                          defaultWeight: FontWeight.w800,
                          letterSpacing: 1.0,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 1),
                      Text(
                        c.message,
                        style: c.resolveMessageStyle(
                          defaultColor: c.onColorMuted,
                          defaultSize: 13,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                if (action != null) ...[const SizedBox(width: 10), action],
                ?close,
              ],
            ),
          ),
          ?progress,
        ],
      ),
    );
  }

  /// Style 18: Bubble — modern chat speech bubble with smooth Bezier tail and
  /// crisp avatar badge.
  static Widget bubble(SnackBarStyleConfig c) {
    final fg = c.onColor;
    final tailColor = c.darken(0.06);
    final action = c.buildActionButton(foregroundColor: fg, radius: 12);
    final close = c.buildCloseButton(color: fg);

    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(
          left: 0,
          bottom: 0,
          child: CustomPaint(
            size: const Size(16, 16),
            painter: BubbleTailPainter(tailColor),
          ),
        ),
        Container(
          margin: const EdgeInsets.only(left: 11),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topRight,
              end: Alignment.bottomLeft,
              colors: [c.lighten(0.04), tailColor],
            ),
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(20),
              topRight: Radius.circular(20),
              bottomRight: Radius.circular(20),
              bottomLeft: Radius.circular(4),
            ),
            border: Border.all(
              color: c.isLightColor
                  ? const Color(0xFFCBD5E1)
                  : Colors.white.withValues(alpha: 0.18),
            ),
            boxShadow: [
              BoxShadow(
                color: c.darken(0.2).withValues(alpha: 0.28),
                blurRadius: 16,
                offset: const Offset(0, 7),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: c.isLightColor
                      ? const Color(0xFF0F172A).withValues(alpha: 0.09)
                      : Colors.white.withValues(alpha: 0.22),
                  shape: BoxShape.circle,
                ),
                child: Icon(c.icon, color: fg, size: 19),
              ),
              const SizedBox(width: 11),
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
                              defaultColor: fg,
                              defaultSize: 13.5,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                        if (c.timestamp != null)
                          Text(
                            c.timestamp!,
                            style: TextStyle(
                              color: c.onColorMuted,
                              fontSize: 10.5,
                              decoration: TextDecoration.none,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 1.5),
                    Text(
                      c.message,
                      style: c.resolveMessageStyle(
                        defaultColor: c.onColorMuted,
                        defaultSize: 12.8,
                      ),
                      maxLines: 3,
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
    );
  }

  /// Style 24: Diagonal — sleek skewed parallelogram card with an outer
  /// matching drop shadow painter (no clipped shadow!) and accent slash.
  static Widget diagonal(SnackBarStyleConfig c) {
    final fg = c.onColor;
    final action = c.buildActionButton(foregroundColor: fg, radius: 6);
    final close = c.buildCloseButton(color: fg);

    return CustomPaint(
      painter: DiagonalShadowPainter(
        slant: 14,
        color: c.darken(0.28).withValues(alpha: 0.36),
      ),
      child: ClipPath(
        clipper: const DiagonalClipper(slant: 14),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              colors: [c.darken(0.10), c.color, c.lighten(0.06)],
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                left: 0,
                top: 0,
                bottom: 0,
                child: Container(
                  width: 24,
                  color: Colors.white.withValues(
                    alpha: c.isLightColor ? 0.5 : 0.16,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(26, 13, 24, 13),
                child: Row(
                  children: [
                    Icon(c.icon, color: fg, size: 24),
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
                              defaultSize: 12.8,
                              defaultWeight: FontWeight.w800,
                              letterSpacing: 0.8,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: 1.5),
                          Text(
                            c.message,
                            style: c.resolveMessageStyle(
                              defaultColor: c.onColorMuted,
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
      ),
    );
  }
}
