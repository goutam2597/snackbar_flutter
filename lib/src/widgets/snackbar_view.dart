import 'package:material_ui/material_ui.dart';

import '../enums/snackbar_style.dart';
import '../enums/snackbar_type.dart';
import '../styles/snackbar_style_config.dart';
import '../styles/style_factory.dart';
import '../utils/snackbar_helpers.dart';

/// A standalone inline widget that renders any [SnackBarStyle] without needing
/// an [Overlay]. Useful for style previews, galleries, settings screens, and
/// golden tests.
class SnackBarView extends StatelessWidget {
  final String message;
  final String? title;
  final SnackBarType type;
  final SnackBarStyle style;
  final IconData? customIcon;
  final Color? customColor;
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

  const SnackBarView({
    super.key,
    required this.message,
    this.title,
    this.type = SnackBarType.info,
    this.style = SnackBarStyle.classic,
    this.customIcon,
    this.customColor,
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

  @override
  Widget build(BuildContext context) {
    final config = SnackBarStyleConfig(
      message: message,
      title: title ?? SnackBarHelpers.getTitle(type),
      color: customColor ?? SnackBarHelpers.getColors(type),
      icon: customIcon ?? SnackBarHelpers.getIcon(type),
      type: type,
      actionLabel: actionLabel,
      onActionPressed: onActionPressed,
      onClose: onClose,
      showCloseButton: showCloseButton,
      showProgressBar: showProgressBar,
      showCountdown: showCountdown,
      progress: progress,
      remainingSeconds: remainingSeconds,
      timestamp: timestamp,
      titleColor: titleColor,
      messageColor: messageColor,
      titleFontSize: titleFontSize,
      messageFontSize: messageFontSize,
      titleFontWeight: titleFontWeight,
      messageFontWeight: messageFontWeight,
      borderRadius: borderRadius,
    );

    return StyleFactory.buildStyle(style, config);
  }
}
