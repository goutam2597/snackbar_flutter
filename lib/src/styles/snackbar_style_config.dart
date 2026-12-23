import 'package:material_ui/material_ui.dart';

import '../enums/snackbar_type.dart';

/// Shared configuration and smart contrast/theme helpers passed to every style.
class SnackBarStyleConfig {
  final String message;
  final String title;
  final Color color;
  final IconData icon;
  final SnackBarType type;
  final String? actionLabel;
  final VoidCallback? onActionPressed;
  final VoidCallback? onClose;
  final bool showCloseButton;
  final bool showProgressBar;
  final bool showCountdown;
  final double? progress;
  final int? remainingSeconds;
  final String? timestamp;
  final Color? titleColor;
  final Color? messageColor;
  final double? titleFontSize;
  final double? messageFontSize;
  final FontWeight? titleFontWeight;
  final FontWeight? messageFontWeight;
  final double? borderRadius;

  const SnackBarStyleConfig({
    required this.message,
    required this.title,
    required this.color,
    required this.icon,
    this.type = SnackBarType.info,
    this.actionLabel,
    this.onActionPressed,
    this.onClose,
    this.showCloseButton = false,
    this.showProgressBar = false,
    this.showCountdown = false,
    this.progress,
    this.remainingSeconds,
    this.timestamp,
    this.titleColor,
    this.messageColor,
    this.titleFontSize,
    this.messageFontSize,
    this.titleFontWeight,
    this.messageFontWeight,
    this.borderRadius,
  });

  /// True when the base [color] is bright enough to require dark foreground ink.
  bool get isLightColor => color.computeLuminance() > 0.55;

  /// Foreground color with guaranteed contrast against [color].
  Color get onColor => isLightColor ? const Color(0xFF0F172A) : Colors.white;

  /// Secondary foreground color with guaranteed contrast against [color].
  Color get onColorMuted => isLightColor
      ? const Color(0xFF475569)
      : Colors.white.withValues(alpha: 0.88);

  /// Accent color safe for icons, borders, and titles on light surfaces.
  Color get readableAccent =>
      isLightColor ? const Color(0xFF334155) : darken(0.06);

  /// Shift hue and optionally tune saturation/lightness via HSL.
  Color shiftHsl({
    double hueDelta = 0,
    double saturationDelta = 0,
    double lightnessDelta = 0,
  }) {
    final hsl = HSLColor.fromColor(color);
    final hue = (hsl.hue + hueDelta) % 360;
    final sat = (hsl.saturation + saturationDelta).clamp(0.0, 1.0);
    final light = (hsl.lightness + lightnessDelta).clamp(0.0, 1.0);
    return hsl
        .withHue(hue < 0 ? hue + 360 : hue)
        .withSaturation(sat)
        .withLightness(light)
        .toColor();
  }

  Color darken([double amount = 0.14]) =>
      shiftHsl(lightnessDelta: -amount, saturationDelta: 0.04);

  Color lighten([double amount = 0.14]) => shiftHsl(lightnessDelta: amount);

  /// Rich multi-stop gradient derived harmoniously from [type] and [color].
  List<Color> get gradientColors {
    if (type == SnackBarType.gradient) {
      return const [Color(0xFF6366F1), Color(0xFF8B5CF6), Color(0xFFEC4899)];
    }
    if (isLightColor) {
      return [const Color(0xFFFFFFFF), color, const Color(0xFFE2E8F0)];
    }
    return [
      shiftHsl(hueDelta: -18, saturationDelta: 0.06, lightnessDelta: 0.06),
      color,
      shiftHsl(hueDelta: 22, saturationDelta: 0.08, lightnessDelta: -0.10),
    ];
  }

  /// Resolves a title [TextStyle] respecting user overrides and stripping yellow underlines.
  TextStyle resolveTitleStyle({
    Color? defaultColor,
    double defaultSize = 14.5,
    FontWeight defaultWeight = FontWeight.w700,
    double letterSpacing = -0.2,
    double height = 1.2,
    String? fontFamily,
    List<Shadow>? shadows,
  }) {
    return TextStyle(
      color: titleColor ?? defaultColor ?? onColor,
      fontSize: titleFontSize ?? defaultSize,
      fontWeight: titleFontWeight ?? defaultWeight,
      letterSpacing: letterSpacing,
      height: height,
      fontFamily: fontFamily,
      shadows: shadows,
      decoration: TextDecoration.none,
    );
  }

  /// Resolves a message [TextStyle] respecting user overrides and stripping yellow underlines.
  TextStyle resolveMessageStyle({
    Color? defaultColor,
    double defaultSize = 12.8,
    FontWeight defaultWeight = FontWeight.w400,
    double letterSpacing = 0.0,
    double height = 1.32,
    String? fontFamily,
  }) {
    return TextStyle(
      color: messageColor ?? defaultColor ?? onColorMuted,
      fontSize: messageFontSize ?? defaultSize,
      fontWeight: messageFontWeight ?? defaultWeight,
      letterSpacing: letterSpacing,
      height: height,
      fontFamily: fontFamily,
      decoration: TextDecoration.none,
    );
  }

  /// Renders a compact circular countdown indicator showing remaining seconds
  /// and an animated arc matching [progress].
  Widget? buildCountdownBadge({
    Color? color,
    double size = 20,
    double strokeWidth = 2.0,
  }) {
    if (!showCountdown) return null;
    final fg = color ?? onColor;
    final pct = (progress ?? 0.72).clamp(0.0, 1.0);
    final secs = remainingSeconds ?? 5;

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CircularProgressIndicator(
            value: pct,
            strokeWidth: strokeWidth,
            color: fg,
            backgroundColor: fg.withValues(alpha: 0.24),
          ),
          Text(
            '$secs',
            style: TextStyle(
              color: fg,
              fontSize: size * 0.48,
              fontWeight: FontWeight.w800,
              height: 1.0,
              fontFeatures: const [FontFeature.tabularFigures()],
              decoration: TextDecoration.none,
            ),
          ),
        ],
      ),
    );
  }

  /// Build an optional crisp action pill button matching the current style surface.
  Widget? buildActionButton({
    Color? backgroundColor,
    Color? foregroundColor,
    Color? borderColor,
    double radius = 10,
    EdgeInsets padding = const EdgeInsets.symmetric(
      horizontal: 12,
      vertical: 7,
    ),
    double fontSize = 11.5,
  }) {
    if (actionLabel == null) return null;
    final fg = foregroundColor ?? onColor;
    final bg =
        backgroundColor ??
        (isLightColor
            ? const Color(0xFF0F172A).withValues(alpha: 0.08)
            : Colors.white.withValues(alpha: 0.18));
    final countdown = showCountdown
        ? buildCountdownBadge(color: fg, size: 18, strokeWidth: 1.8)
        : null;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onActionPressed,
        borderRadius: BorderRadius.circular(radius),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(radius),
            border: borderColor != null
                ? Border.all(color: borderColor, width: 1)
                : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (countdown != null) ...[countdown, const SizedBox(width: 6)],
              Text(
                actionLabel!,
                style: TextStyle(
                  color: fg,
                  fontSize: fontSize,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.4,
                  decoration: TextDecoration.none,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Optional dismiss close icon button.
  Widget? buildCloseButton({Color? color, double size = 16}) {
    if (!showCloseButton && onClose == null) return null;
    if (!showCloseButton) return null;
    final iconColor = (color ?? onColor).withValues(alpha: 0.72);
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onClose,
        borderRadius: BorderRadius.circular(14),
        child: Padding(
          padding: const EdgeInsets.all(4),
          child: Icon(Icons.close_rounded, size: size, color: iconColor),
        ),
      ),
    );
  }

  /// Renders a smooth horizontal progress bar when [showProgressBar] is true
  /// or when a style natively displays one (via [forceShow]).
  Widget? buildProgressBar({
    Color? trackColor,
    Color? barColor,
    double height = 3.5,
    bool forceShow = false,
  }) {
    if (!forceShow && !showProgressBar) return null;
    final value = (progress ?? 0.68).clamp(0.0, 1.0);
    final effectiveBar = barColor ?? onColor;
    final effectiveTrack = trackColor ?? effectiveBar.withValues(alpha: 0.2);

    return SizedBox(
      height: height,
      width: double.infinity,
      child: Stack(
        children: [
          Container(color: effectiveTrack),
          FractionallySizedBox(
            alignment: Alignment.centerLeft,
            widthFactor: value,
            child: Container(
              decoration: BoxDecoration(
                color: effectiveBar,
                borderRadius: BorderRadius.horizontal(
                  right: Radius.circular(height),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
