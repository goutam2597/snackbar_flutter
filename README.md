# Snackbar Flutter

![Snackbar Flutter v2.0 Banner](https://raw.githubusercontent.com/goutam2597/snackbar_flutter/main/screenshots/banner.png)

A lightweight, zero-dependency Flutter package with **36 snackbar styles** — from restrained **single-line native iOS & Material snackbars** for everyday production apps to glassmorphism, aurora, dynamic island, cyberpunk, neo-brutalist, neon, and pixel art.

[![Live Demo](https://img.shields.io/badge/Live-Demo-0F172A?style=for-the-badge&logo=flutter)](https://snackbar.monomarket.site/)
[![pub package](https://img.shields.io/pub/v/snackbar_flutter.svg?style=for-the-badge&color=10B981)](https://pub.dev/packages/snackbar_flutter)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg?style=for-the-badge)](LICENSE)

---

## ✨ What's New in v2.0.0

- **4 Native Single-Line Styles** (`iosToast`, `materialSingleLine`, `nativeAlert`, `slimLine`) — regular everyday heights (40–48px) for clean, understated apps.
- **All 24 Existing Styles Completely Redesigned** — real `BackdropFilter` blur on `frosted`, `glass`, and `ios`; true content-hugging `compact`, `pill`, and `iconOnly`; smooth Bezier bubble tail; stepped 8-bit pixel frame; distressed grunge texture; halftone dot fade; edge-to-edge banner; unclipped diagonal outer shadow.
- **8 Brand-New Modern Styles** (`aurora`, `dynamicIsland`, `cyberpunk`, `brutalist`, `spotlight`, `progressBar`, `ribbon`, `timeline`).
- **New `SnackBarView` Widget** — render any style inline anywhere (galleries, cards, settings previews) with no `Overlay` required.
- **Live Countdown Progress Bar & Close Button** — `showProgressBar: true`, `showCloseButton: true`, `timestamp`, `borderRadius`.
- **Smart Contrast Adaptation** — `SnackBarType.light` automatically switches to crisp dark ink across all styles.
- **Multi-Snackbar Stacking** — `replaceExisting: false` neatly stacks notifications instead of overlapping.
- **Fixed All v1 Bugs** — typography overrides (`titleColor`, `messageColor`, `titleFontSize`, `messageFontSize`, `titleFontWeight`, `messageFontWeight`) now apply across every style, cancelable auto-dismiss `Timer`, stable `Dismissible` keys, and safe-area-aware margins.

---

## 📱 Real Device Preview (Pixel 7 Pro)

| Light Catalog (Native Single-Line) | Live `iosToast` Overlay | Dark Mode (Modern) | Dark Mode (Effects) |
|:---:|:---:|:---:|:---:|
| ![Light Catalog](https://raw.githubusercontent.com/goutam2597/snackbar_flutter/main/screenshots/device_gallery.png) | ![Live iOS Toast Overlay](https://raw.githubusercontent.com/goutam2597/snackbar_flutter/main/screenshots/device_overlay.png) | ![Dark Mode Modern](https://raw.githubusercontent.com/goutam2597/snackbar_flutter/main/screenshots/device_dark.png) | ![Dark Mode Effects](https://raw.githubusercontent.com/goutam2597/snackbar_flutter/main/screenshots/device_effects.png) |

---

## 🎨 Visual Gallery (All 36 Styles)

### Native Single-Line Styles (33–36)
Regular, compact everyday sizes for iOS & Android apps:
![Native Single-Line Styles](https://raw.githubusercontent.com/goutam2597/snackbar_flutter/main/screenshots/styles_native.png)

### Core Styles (1–8)
![Core Styles](https://raw.githubusercontent.com/goutam2597/snackbar_flutter/main/screenshots/styles_core.png)

### New Modern Styles (25–32)
![Modern v2.0 Styles](https://raw.githubusercontent.com/goutam2597/snackbar_flutter/main/screenshots/styles_modern.png)

### Effect & Texture Styles
![Effect and Texture Styles](https://raw.githubusercontent.com/goutam2597/snackbar_flutter/main/screenshots/styles_fx.png)

### Layout & Shape Styles
![Layout and Shape Styles](https://raw.githubusercontent.com/goutam2597/snackbar_flutter/main/screenshots/styles_layout.png)

### 10 Built-in Types
![10 Built-in Types](https://raw.githubusercontent.com/goutam2597/snackbar_flutter/main/screenshots/types_showcase.png)

---

## 🚀 Getting Started

### Installation

```yaml
dependencies:
  snackbar_flutter: ^2.1.1
```

Or run:

```bash
flutter pub add snackbar_flutter
```

### Import

```dart
import 'package:snackbar_flutter/snackbar_flutter.dart';
```

---

## 📖 Usage

### Everyday Single-Line Native Toast (iOS Size)

```dart
CustomSnackBar.show(
  context: context,
  message: 'Link copied to clipboard',
  type: SnackBarType.success,
  style: SnackBarStyle.iosToast,
);
```

### Standard Material Single-Line Snackbar

```dart
CustomSnackBar.show(
  context: context,
  message: 'Message archived',
  style: SnackBarStyle.materialSingleLine,
  actionLabel: 'UNDO',
  onActionPressed: () {
    // Undo logic
  },
);
```

### Undo Countdown Timer

Show a live circular countdown ring inside the action button and run `onCountdownComplete` only if the user doesn't tap **Undo**:

```dart
CustomSnackBar.show(
  context: context,
  message: 'Email archived',
  style: SnackBarStyle.materialSingleLine,
  duration: const Duration(seconds: 5),
  actionLabel: 'UNDO',
  showCountdown: true,
  dismissOnAction: true,
  onActionPressed: () {
    // Restore the email
  },
  onCountdownComplete: () {
    // Commit the archive after timer expires
  },
);
```

### Full Options Example

```dart
CustomSnackBar.show(
  context: context,
  title: 'Deployment Complete',
  message: 'Version 2.0.0 is now live across all regions.',
  type: SnackBarType.success,
  style: SnackBarStyle.progressBar,
  position: SnackBarPosition.top,
  duration: const Duration(seconds: 4),
  showProgressBar: true,
  showCloseButton: true,
  timestamp: 'now',
  borderRadius: 16,
  actionLabel: 'VIEW',
  onActionPressed: () {},
  onTap: () {},
  dismissible: true,
  dismissDirection: SnackBarDismissDirection.any,
  replaceExisting: true,
  customIcon: Icons.rocket_launch_rounded,
  customColor: const Color(0xFF10B981),
  titleColor: const Color(0xFF0F172A),
  messageColor: const Color(0xFF475569),
  titleFontSize: 15,
  messageFontSize: 13,
  titleFontWeight: FontWeight.w700,
  messageFontWeight: FontWeight.w400,
);
```

### Inline Preview Widget (No Overlay Required)

```dart
const SnackBarView(
  title: 'Aurora',
  message: 'Render any style directly inside lists, cards, or previews.',
  type: SnackBarType.primary,
  style: SnackBarStyle.aurora,
  actionLabel: 'VIEW',
);
```

### Stacking & Manual Dismiss

```dart
// Allow multiple snackbars stacked neatly
CustomSnackBar.show(
  context: context,
  message: 'Uploading photo 1...',
  replaceExisting: false,
);

CustomSnackBar.show(
  context: context,
  message: 'Uploading photo 2...',
  replaceExisting: false,
);

// Dismiss most recent
CustomSnackBar.dismiss();

// Dismiss all active snackbars
CustomSnackBar.dismissAll();

// Check if any snackbar is visible
final bool visible = CustomSnackBar.isShowing;
```

### Custom Builder (Full Control)

```dart
CustomSnackBar.show(
  context: context,
  message: 'Custom notification',
  title: 'Custom',
  customBuilder: (context, title, message, color, icon) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.white),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(color: Colors.white, decoration: TextDecoration.none),
            ),
          ),
        ],
      ),
    );
  },
);
```

---

## 🎛️ All 36 Styles

| Category | Styles |
|---|---|
| **Native Single-Line** | `iosToast`, `materialSingleLine`, `nativeAlert`, `slimLine` |
| **Core** | `classic`, `frosted`, `minimal`, `gradient`, `floating`, `material`, `ios`, `outlined` |
| **Modern (New v2.0)** | `aurora`, `dynamicIsland`, `cyberpunk`, `brutalist`, `spotlight`, `progressBar`, `ribbon`, `timeline` |
| **Effects** | `neon`, `glass`, `neumorphic`, `pixel`, `grunge`, `stripe`, `threeDimensional`, `dotted` |
| **Layouts** | `compact`, `pill`, `iconOnly`, `card`, `expanded`, `banner`, `bubble`, `diagonal` |

---

## 🎯 Built-in Types (10)

`success`, `error`, `warning`, `info`, `primary`, `secondary`, `dark`, `light`, `gradient`, `custom`

---

## ⚙️ Parameters

| Parameter | Type | Default | Description |
|---|---|---|---|
| `context` | `BuildContext` | **required** | Build context with an `Overlay` |
| `message` | `String` | **required** | Body text |
| `type` | `SnackBarType` | `info` | Preset color & icon theme |
| `style` | `SnackBarStyle` | `classic` | Visual style (36 options) |
| `position` | `SnackBarPosition` | `bottom` | `top` or `bottom` |
| `duration` | `Duration` | `3s` | Display duration before auto-dismiss |
| `title` | `String?` | auto | Optional header title |
| `customIcon` | `IconData?` | `null` | Overrides type icon |
| `customColor` | `Color?` | `null` | Overrides type color |
| `onTap` | `VoidCallback?` | `null` | Tap callback |
| `actionLabel` | `String?` | `null` | Optional action button label |
| `onActionPressed` | `VoidCallback?` | `null` | Action button callback |
| `dismissible` | `bool` | `true` | Enable swipe to dismiss |
| `dismissDirection` | `SnackBarDismissDirection` | `any` | `left`, `right`, `top`, `bottom`, `any` |
| `showCloseButton` | `bool` | `false` | Show trailing close icon button |
| `showProgressBar` | `bool` | `false` | Show live countdown bar |
| `showCountdown` | `bool` | `false` | Show circular undo countdown ring & seconds |
| `onCountdownComplete` | `VoidCallback?` | `null` | Fires only if timer expires without user action |
| `dismissOnAction` | `bool` | `false` | Immediately dismiss when action button is tapped |
| `timestamp` | `String?` | `null` | Optional timestamp (e.g. `'now'`) |
| `width` | `double?` | `null` | Fixed width override |
| `margin` | `EdgeInsets?` | safe-area | Custom outer margin |
| `borderRadius` | `double?` | style default | Corner radius override |
| `replaceExisting` | `bool` | `true` | Replace existing or stack multiple |
| `titleColor` / `messageColor` | `Color?` | auto | Custom text colors |
| `titleFontSize` / `messageFontSize` | `double?` | style default | Custom font sizes |
| `titleFontWeight` / `messageFontWeight` | `FontWeight?` | style default | Custom font weights |
| `customBuilder` | `Widget Function(...)?` | `null` | Full custom widget builder |

---

## 🎮 Running the Example

```bash
cd example
flutter run
```

The interactive web demo is live at [snackbar.monomarket.site](https://snackbar.monomarket.site/) (built inside the `snackbar/` subfolder).

---

## 🐛 Issues & Contributing

Found a bug or have an idea? Open an issue or PR at [github.com/goutam2597/snackbar_flutter](https://github.com/goutam2597/snackbar_flutter/issues).

## 📄 License

MIT License — see [LICENSE](LICENSE) for details.
