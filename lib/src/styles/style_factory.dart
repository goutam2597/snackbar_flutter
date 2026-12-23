import 'package:material_ui/material_ui.dart';

import '../enums/snackbar_style.dart';
import 'core_styles.dart';
import 'fx_styles.dart';
import 'layout_styles.dart';
import 'modern_styles.dart';
import 'native_styles.dart';
import 'snackbar_style_config.dart';

/// Factory dispatching each [SnackBarStyle] to its redesigned builder.
class StyleFactory {
  static Widget buildStyle(SnackBarStyle style, SnackBarStyleConfig config) {
    switch (style) {
      case SnackBarStyle.classic:
        return CoreStyles.classic(config);
      case SnackBarStyle.frosted:
        return CoreStyles.frosted(config);
      case SnackBarStyle.minimal:
        return CoreStyles.minimal(config);
      case SnackBarStyle.gradient:
        return CoreStyles.gradient(config);
      case SnackBarStyle.floating:
        return CoreStyles.floating(config);
      case SnackBarStyle.material:
        return CoreStyles.material(config);
      case SnackBarStyle.ios:
        return CoreStyles.ios(config);
      case SnackBarStyle.outlined:
        return CoreStyles.outlined(config);
      case SnackBarStyle.compact:
        return LayoutStyles.compact(config);
      case SnackBarStyle.expanded:
        return LayoutStyles.expanded(config);
      case SnackBarStyle.iconOnly:
        return LayoutStyles.iconOnly(config);
      case SnackBarStyle.neon:
        return FxStyles.neon(config);
      case SnackBarStyle.neumorphic:
        return FxStyles.neumorphic(config);
      case SnackBarStyle.card:
        return LayoutStyles.card(config);
      case SnackBarStyle.pill:
        return LayoutStyles.pill(config);
      case SnackBarStyle.banner:
        return LayoutStyles.banner(config);
      case SnackBarStyle.grunge:
        return FxStyles.grunge(config);
      case SnackBarStyle.bubble:
        return LayoutStyles.bubble(config);
      case SnackBarStyle.stripe:
        return FxStyles.stripe(config);
      case SnackBarStyle.pixel:
        return FxStyles.pixel(config);
      case SnackBarStyle.glass:
        return FxStyles.glass(config);
      case SnackBarStyle.threeDimensional:
        return FxStyles.threeDimensional(config);
      case SnackBarStyle.dotted:
        return FxStyles.dotted(config);
      case SnackBarStyle.diagonal:
        return LayoutStyles.diagonal(config);
      case SnackBarStyle.brutalist:
        return ModernStyles.brutalist(config);
      case SnackBarStyle.cyberpunk:
        return ModernStyles.cyberpunk(config);
      case SnackBarStyle.dynamicIsland:
        return ModernStyles.dynamicIsland(config);
      case SnackBarStyle.aurora:
        return ModernStyles.aurora(config);
      case SnackBarStyle.ribbon:
        return ModernStyles.ribbon(config);
      case SnackBarStyle.timeline:
        return ModernStyles.timeline(config);
      case SnackBarStyle.spotlight:
        return ModernStyles.spotlight(config);
      case SnackBarStyle.progressBar:
        return ModernStyles.progressBar(config);
      case SnackBarStyle.iosToast:
        return NativeStyles.iosToast(config);
      case SnackBarStyle.materialSingleLine:
        return NativeStyles.materialSingleLine(config);
      case SnackBarStyle.nativeAlert:
        return NativeStyles.nativeAlert(config);
      case SnackBarStyle.slimLine:
        return NativeStyles.slimLine(config);
    }
  }
}
