import 'package:material_ui/material_ui.dart';

import 'enums/dismiss_direction.dart';
import 'enums/snackbar_position.dart';
import 'enums/snackbar_style.dart';
import 'enums/snackbar_type.dart';
import 'utils/snackbar_helpers.dart';
import 'widgets/snackbar_widget.dart';

/// Main CustomSnackBar API for displaying highly customizable animated
/// snackbar notifications with 32 pre-built styles.
class CustomSnackBar {
  static final List<OverlayEntry> _activeEntries = [];
  static OverlayEntry? _currentOverlayEntry;

  /// Returns `true` when at least one snackbar is currently displayed.
  static bool get isShowing => _activeEntries.any((entry) => entry.mounted);

  /// Show a snackbar overlay with the specified configuration.
  static void show({
    required BuildContext context,
    required String message,
    SnackBarType type = SnackBarType.info,
    SnackBarStyle style = SnackBarStyle.classic,
    SnackBarPosition position = SnackBarPosition.bottom,
    Duration duration = const Duration(seconds: 3),
    String? title,
    IconData? customIcon,
    Color? customColor,
    VoidCallback? onTap,
    String? actionLabel,
    VoidCallback? onActionPressed,
    VoidCallback? onCountdownComplete,
    bool dismissible = true,
    bool dismissOnAction = false,
    bool showCloseButton = false,
    bool showProgressBar = false,
    bool showCountdown = false,
    String? timestamp,
    double? width,
    EdgeInsets? margin,
    double? borderRadius,
    bool replaceExisting = true,
    SnackBarDismissDirection dismissDirection = SnackBarDismissDirection.any,
    Color? titleColor,
    Color? messageColor,
    double? titleFontSize,
    double? messageFontSize,
    FontWeight? titleFontWeight,
    FontWeight? messageFontWeight,
    Widget Function(BuildContext, String, String, Color, IconData)?
    customBuilder,
  }) {
    final colors = customColor ?? SnackBarHelpers.getColors(type);
    final icon = customIcon ?? SnackBarHelpers.getIcon(type);
    final snackBarTitle = title ?? SnackBarHelpers.getTitle(type);

    final overlay = Overlay.of(context);

    // Clean up any stale unmounted entries
    _activeEntries.removeWhere((entry) => !entry.mounted);

    if (replaceExisting) {
      dismissAll();
    }

    // Offset multiple stacked snackbars so they stay visible instead of overlapping
    final double stackOffset = replaceExisting
        ? 0.0
        : (_activeEntries.length * 10.0).clamp(0.0, 40.0);

    late OverlayEntry overlayEntry;

    overlayEntry = OverlayEntry(
      builder: (context) => SnackBarWidget(
        message: message,
        title: snackBarTitle,
        type: type,
        style: style,
        position: position,
        duration: duration,
        colors: colors,
        icon: icon,
        onTap: onTap,
        actionLabel: actionLabel,
        onActionPressed: onActionPressed,
        onCountdownComplete: onCountdownComplete,
        dismissible: dismissible,
        dismissOnAction: dismissOnAction,
        showCloseButton: showCloseButton,
        showProgressBar: showProgressBar,
        showCountdown: showCountdown,
        timestamp: timestamp,
        width: width,
        margin: margin,
        borderRadius: borderRadius,
        stackOffset: stackOffset,
        dismissDirection: dismissDirection,
        titleColor: titleColor,
        messageColor: messageColor,
        titleFontSize: titleFontSize,
        messageFontSize: messageFontSize,
        titleFontWeight: titleFontWeight,
        messageFontWeight: messageFontWeight,
        customBuilder: customBuilder,
        onDismiss: () {
          if (overlayEntry.mounted) {
            overlayEntry.remove();
          }
          _activeEntries.remove(overlayEntry);
          if (_currentOverlayEntry == overlayEntry) {
            _currentOverlayEntry = _activeEntries.isNotEmpty
                ? _activeEntries.last
                : null;
          }
        },
      ),
    );

    _activeEntries.add(overlayEntry);
    _currentOverlayEntry = overlayEntry;
    overlay.insert(overlayEntry);
  }

  /// Manually dismiss the most recently shown snackbar.
  static void dismiss() {
    if (_currentOverlayEntry != null) {
      if (_currentOverlayEntry!.mounted) {
        _currentOverlayEntry!.remove();
      }
      _activeEntries.remove(_currentOverlayEntry);
      _currentOverlayEntry = _activeEntries.isNotEmpty
          ? _activeEntries.last
          : null;
    }
  }

  /// Manually dismiss all currently visible snackbars.
  static void dismissAll() {
    final snapshot = List<OverlayEntry>.from(_activeEntries);
    _activeEntries.clear();
    _currentOverlayEntry = null;
    for (final entry in snapshot) {
      if (entry.mounted) {
        entry.remove();
      }
    }
  }
}
