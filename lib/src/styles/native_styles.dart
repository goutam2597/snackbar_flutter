import 'dart:ui' show ImageFilter;

import 'package:material_ui/material_ui.dart';

import 'snackbar_style_config.dart';

/// Restrained, everyday single-line native-sized snackbar styles:
/// [iosToast], [materialSingleLine], [nativeAlert], and [slimLine].
class NativeStyles {
  /// Style 33: Native iOS-sized single-line toast — clean compact pill/bar
  /// (~40px height) with subtle frosted blur, crisp 13.5px label, and minimal shadow.
  static Widget iosToast(SnackBarStyleConfig c) {
    final radius = c.borderRadius ?? 20.0;
    final iconColor = c.isLightColor ? const Color(0xFF475569) : c.color;
    final action = c.buildActionButton(
      foregroundColor: iconColor,
      backgroundColor: Colors.transparent,
      radius: 8,
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
      fontSize: 13,
    );

    return Align(
      alignment: Alignment.center,
      heightFactor: 1,
      child: Container(
        constraints: const BoxConstraints(minHeight: 40, maxWidth: 380),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.12),
              blurRadius: 16,
              offset: const Offset(0, 6),
            ),
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.04),
              blurRadius: 3,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(radius),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
              decoration: BoxDecoration(
                color: const Color(0xFFF9F9FB).withValues(alpha: 0.92),
                borderRadius: BorderRadius.circular(radius),
                border: Border.all(
                  color: Colors.black.withValues(alpha: 0.08),
                  width: 0.8,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(c.icon, color: iconColor, size: 17),
                  const SizedBox(width: 8),
                  Flexible(
                    child: Text(
                      c.message,
                      style: c.resolveMessageStyle(
                        defaultColor: const Color(0xFF1C1C1E),
                        defaultSize: 13.5,
                        defaultWeight: FontWeight.w500,
                        height: 1.2,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (action != null) ...[const SizedBox(width: 8), action],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Style 34: Standard Material 3 single-line snackbar (48px height) on
  /// inverse dark surface with crisp white text and inline text action.
  static Widget materialSingleLine(SnackBarStyleConfig c) {
    final radius = c.borderRadius ?? 6.0;
    final actionColor = c.isLightColor
        ? const Color(0xFF93C5FD)
        : c.lighten(0.18);
    final actionCountdown = c.showCountdown
        ? c.buildCountdownBadge(color: actionColor, size: 18, strokeWidth: 1.8)
        : null;
    final action = c.actionLabel != null
        ? Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: c.onActionPressed,
              borderRadius: BorderRadius.circular(4),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (actionCountdown != null) ...[
                      actionCountdown,
                      const SizedBox(width: 6),
                    ],
                    Text(
                      c.actionLabel!,
                      style: TextStyle(
                        color: actionColor,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.15,
                        decoration: TextDecoration.none,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        : null;
    final close = c.buildCloseButton(color: Colors.white, size: 18);

    return Container(
      constraints: const BoxConstraints(minHeight: 48),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF313033),
        borderRadius: BorderRadius.circular(radius),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.24),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              c.message,
              style: c.resolveMessageStyle(
                defaultColor: const Color(0xFFF4EFF4),
                defaultSize: 13.8,
                defaultWeight: FontWeight.w400,
                height: 1.25,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          ?action,
          ?close,
        ],
      ),
    );
  }

  /// Style 35: Clean single-line everyday app alert (44px height) with subtle
  /// tinted surface, crisp 1px border, small leading icon, and optional action.
  static Widget nativeAlert(SnackBarStyleConfig c) {
    final radius = c.borderRadius ?? 10.0;
    final accent = c.readableAccent;
    final bg = c.isLightColor
        ? const Color(0xFFF8FAFC)
        : Color.alphaBlend(c.color.withValues(alpha: 0.08), Colors.white);
    final borderCol = c.isLightColor
        ? const Color(0xFFE2E8F0)
        : c.color.withValues(alpha: 0.28);
    final action = c.buildActionButton(
      foregroundColor: accent,
      backgroundColor: Colors.transparent,
      radius: 6,
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      fontSize: 12.5,
    );
    final close = c.buildCloseButton(color: const Color(0xFF64748B), size: 16);

    return Container(
      constraints: const BoxConstraints(minHeight: 44),
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: borderCol, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(c.icon, color: accent, size: 18),
          const SizedBox(width: 9),
          Expanded(
            child: Text(
              c.message,
              style: c.resolveMessageStyle(
                defaultColor: const Color(0xFF18181B),
                defaultSize: 13.5,
                defaultWeight: FontWeight.w500,
                height: 1.2,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (action != null) ...[const SizedBox(width: 6), action],
          ?close,
        ],
      ),
    );
  }

  /// Style 36: Ultra-minimal single-line white bar (42px height) with a tiny
  /// colored status dot, hairline border, and restrained slate typography.
  static Widget slimLine(SnackBarStyleConfig c) {
    final radius = c.borderRadius ?? 10.0;
    final dotColor = c.isLightColor ? const Color(0xFF475569) : c.color;
    final slimCountdown = c.showCountdown
        ? c.buildCountdownBadge(
            color: const Color(0xFF111827),
            size: 18,
            strokeWidth: 1.8,
          )
        : null;
    final action = c.actionLabel != null
        ? Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: c.onActionPressed,
              borderRadius: BorderRadius.circular(4),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (slimCountdown != null) ...[
                      slimCountdown,
                      const SizedBox(width: 6),
                    ],
                    Text(
                      c.actionLabel!,
                      style: const TextStyle(
                        color: Color(0xFF111827),
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        decoration: TextDecoration.none,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )
        : null;
    final close = c.buildCloseButton(color: const Color(0xFF9CA3AF), size: 16);

    return Container(
      constraints: const BoxConstraints(minHeight: 42),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: const Color(0xFFE5E7EB), width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.07),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              c.message,
              style: c.resolveMessageStyle(
                defaultColor: const Color(0xFF1F2937),
                defaultSize: 13.5,
                defaultWeight: FontWeight.w500,
                height: 1.2,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          if (action != null) ...[const SizedBox(width: 8), action],
          ?close,
        ],
      ),
    );
  }
}
