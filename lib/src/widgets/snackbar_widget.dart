import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../enums/dismiss_direction.dart' show SnackBarDismissDirection;
import '../enums/snackbar_position.dart';
import '../enums/snackbar_style.dart';
import '../enums/snackbar_type.dart';
import '../styles/snackbar_style_config.dart';
import '../styles/style_factory.dart';

/// Main animated overlay widget for rendering a snackbar.
class SnackBarWidget extends StatefulWidget {
  final String message;
  final String title;
  final SnackBarType type;
  final SnackBarStyle style;
  final SnackBarPosition position;
  final Duration duration;
  final Color colors;
  final IconData icon;
  final VoidCallback onDismiss;
  final VoidCallback? onTap;
  final String? actionLabel;
  final VoidCallback? onActionPressed;
  final VoidCallback? onCountdownComplete;
  final bool dismissible;
  final bool dismissOnAction;
  final bool showCloseButton;
  final bool showProgressBar;
  final bool showCountdown;
  final String? timestamp;
  final double? width;
  final EdgeInsets? margin;
  final double? borderRadius;
  final double stackOffset;
  final SnackBarDismissDirection dismissDirection;
  final Color? titleColor;
  final Color? messageColor;
  final double? titleFontSize;
  final double? messageFontSize;
  final FontWeight? titleFontWeight;
  final FontWeight? messageFontWeight;
  final Widget Function(BuildContext, String, String, Color, IconData)?
  customBuilder;

  const SnackBarWidget({
    super.key,
    required this.message,
    required this.title,
    required this.type,
    required this.style,
    required this.position,
    required this.duration,
    required this.colors,
    required this.icon,
    required this.onDismiss,
    this.onTap,
    this.actionLabel,
    this.onActionPressed,
    this.onCountdownComplete,
    required this.dismissible,
    this.dismissOnAction = false,
    this.showCloseButton = false,
    this.showProgressBar = false,
    this.showCountdown = false,
    this.timestamp,
    this.width,
    this.margin,
    this.borderRadius,
    this.stackOffset = 0,
    this.dismissDirection = SnackBarDismissDirection.any,
    this.titleColor,
    this.messageColor,
    this.titleFontSize,
    this.messageFontSize,
    this.titleFontWeight,
    this.messageFontWeight,
    this.customBuilder,
  });

  @override
  State<SnackBarWidget> createState() => _SnackBarWidgetState();
}

class _SnackBarWidgetState extends State<SnackBarWidget>
    with TickerProviderStateMixin {
  late final AnimationController _controller;
  late final AnimationController _progressController;
  late final Animation<Offset> _slideAnimation;
  late final Animation<double> _fadeAnimation;
  late final Animation<double> _scaleAnimation;
  final Key _dismissibleKey = UniqueKey();
  Timer? _autoDismissTimer;
  bool _isDismissed = false;
  bool _cancelledByUser = false;

  @override
  void initState() {
    super.initState();
    const animDuration = Duration(milliseconds: 360);

    _controller = AnimationController(
      duration: animDuration,
      reverseDuration: const Duration(milliseconds: 260),
      vsync: this,
    );

    _progressController = AnimationController(
      duration: widget.duration,
      vsync: this,
    )..reverse(from: 1.0);

    final begin = widget.position == SnackBarPosition.top
        ? const Offset(0, -1.05)
        : const Offset(0, 1.05);

    _slideAnimation = Tween<Offset>(begin: begin, end: Offset.zero).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutCubic,
        reverseCurve: Curves.easeInCubic,
      ),
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _scaleAnimation = Tween<double>(begin: 0.92, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOutBack,
        reverseCurve: Curves.easeIn,
      ),
    );

    _controller.forward();

    const reverseMs = 260;
    final waitDuration = widget.duration.inMilliseconds > reverseMs * 2
        ? Duration(milliseconds: widget.duration.inMilliseconds - reverseMs)
        : widget.duration;

    _autoDismissTimer = Timer(waitDuration, _handleAutoDismiss);
  }

  void _handleAutoDismiss() {
    if (_isDismissed) return;
    if (!_cancelledByUser) {
      widget.onCountdownComplete?.call();
    }
    _handleDismiss();
  }

  void _handleActionPressed() {
    _cancelledByUser = true;
    widget.onActionPressed?.call();
    if (widget.dismissOnAction) {
      _handleDismiss();
    }
  }

  void _handleUserClose() {
    _cancelledByUser = true;
    _handleDismiss();
  }

  void _handleDismiss() {
    if (_isDismissed) return;
    _isDismissed = true;
    _autoDismissTimer?.cancel();
    if (!mounted) {
      widget.onDismiss();
      return;
    }
    _controller.reverse().then((_) {
      if (mounted) {
        widget.onDismiss();
      }
    });
  }

  DismissDirection _convertDismissDirection(
    SnackBarDismissDirection direction,
  ) {
    switch (direction) {
      case SnackBarDismissDirection.left:
        return DismissDirection.endToStart;
      case SnackBarDismissDirection.right:
        return DismissDirection.startToEnd;
      case SnackBarDismissDirection.top:
        return DismissDirection.up;
      case SnackBarDismissDirection.bottom:
        return DismissDirection.down;
      case SnackBarDismissDirection.any:
        return DismissDirection.horizontal;
    }
  }

  @override
  void dispose() {
    _autoDismissTimer?.cancel();
    _controller.dispose();
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mediaPadding = MediaQuery.paddingOf(context);
    final isBanner = widget.style == SnackBarStyle.banner;

    final resolvedMargin =
        widget.margin ??
        EdgeInsets.only(
          left: isBanner ? 0 : 16,
          right: isBanner ? 0 : 16,
          top: widget.position == SnackBarPosition.top
              ? (isBanner ? mediaPadding.top : mediaPadding.top + 12) +
                    widget.stackOffset
              : 0,
          bottom: widget.position == SnackBarPosition.bottom
              ? (isBanner ? mediaPadding.bottom : mediaPadding.bottom + 16) +
                    widget.stackOffset
              : 0,
        );

    final bool needsLiveProgress =
        widget.showProgressBar ||
        widget.showCountdown ||
        widget.style == SnackBarStyle.progressBar;

    Widget buildContent(double? progress) {
      final int? remainingSeconds = widget.showCountdown && progress != null
          ? (widget.duration.inMilliseconds * progress / 1000).ceil().clamp(
              0,
              (widget.duration.inMilliseconds / 1000).ceil(),
            )
          : null;

      if (widget.customBuilder != null) {
        return widget.customBuilder!(
          context,
          widget.title,
          widget.message,
          widget.colors,
          widget.icon,
        );
      }

      return StyleFactory.buildStyle(
        widget.style,
        SnackBarStyleConfig(
          message: widget.message,
          title: widget.title,
          color: widget.colors,
          icon: widget.icon,
          type: widget.type,
          actionLabel: widget.actionLabel,
          onActionPressed:
              widget.onActionPressed != null ||
                  widget.dismissOnAction ||
                  widget.showCountdown
              ? _handleActionPressed
              : null,
          onClose: _handleUserClose,
          showCloseButton: widget.showCloseButton,
          showProgressBar: widget.showProgressBar,
          showCountdown: widget.showCountdown,
          progress: progress,
          remainingSeconds: remainingSeconds,
          timestamp: widget.timestamp,
          titleColor: widget.titleColor,
          messageColor: widget.messageColor,
          titleFontSize: widget.titleFontSize,
          messageFontSize: widget.messageFontSize,
          titleFontWeight: widget.titleFontWeight,
          messageFontWeight: widget.messageFontWeight,
          borderRadius: widget.borderRadius,
        ),
      );
    }

    Widget content = needsLiveProgress
        ? AnimatedBuilder(
            animation: _progressController,
            builder: (context, _) => buildContent(_progressController.value),
          )
        : buildContent(null);

    if (widget.onTap != null) {
      content = GestureDetector(onTap: widget.onTap, child: content);
    }

    if (widget.dismissible) {
      content = Dismissible(
        key: _dismissibleKey,
        direction: _convertDismissDirection(widget.dismissDirection),
        onDismissed: (_) {
          if (!_isDismissed) {
            _isDismissed = true;
            _cancelledByUser = true;
            _autoDismissTimer?.cancel();
            widget.onDismiss();
          }
        },
        child: content,
      );
    }

    return Positioned(
      top: widget.position == SnackBarPosition.top ? resolvedMargin.top : null,
      bottom: widget.position == SnackBarPosition.bottom
          ? resolvedMargin.bottom
          : null,
      left: resolvedMargin.left,
      right: resolvedMargin.right,
      child: SlideTransition(
        position: _slideAnimation,
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: ScaleTransition(
            scale: _scaleAnimation,
            child: widget.width != null
                ? Align(
                    alignment: Alignment.center,
                    child: SizedBox(width: widget.width, child: content),
                  )
                : content,
          ),
        ),
      ),
    );
  }
}
