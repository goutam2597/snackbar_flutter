## 2.2.0

* **SEO, Discovery & pub.dev Visibility:**
  - Added 5 pub.dev discovery `topics`: `snackbar`, `toast`, `notification`, `ui`, `widgets`.
  - Added `screenshots` metadata in `pubspec.yaml` so pub.dev displays a visual gallery and search preview card.
  - Optimized package `description` (167 chars) with high-signal Flutter search terms (`snackbar`, `toast`, `notification`, `iOS`, `Material`, `undo countdown timer`, `glassmorphism`).
  - Pointed `homepage` and `documentation` to the live interactive demo at `https://snackbar.monomarket.site/` (verified HTTP 200 OK).
  - Added full web SEO metadata (`meta` description/keywords/canonical/robots, Open Graph, Twitter Card, `og-image.png`, JSON-LD `SoftwareApplication`, `<noscript>` fallback, `robots.txt`, and `sitemap.xml`).
  - Enhanced `README.md` with pub points (`160/160`), likes, and downloads badges, descriptive image alt text, and an SEO-friendly FAQ section.

## 2.1.1

* **Pub.dev Score 160/160 Fixes:**
  - Migrated imports from deprecated `package:flutter/material.dart` to official `package:material_ui/material_ui.dart` (`^1.14.0`, Flutter `>=3.47.0`, Dart `^3.13.0`) to clear all 19 analyzer deprecation infos.
  - Shortened `pubspec.yaml` description to 157 characters (within the 60–180 char guideline).
  - Updated `homepage` to the live GitHub repository URL and removed unreachable `documentation` URL so HTTP HEAD checks pass cleanly.

## 2.1.0

* **Added Undo Countdown Timer:**
  - New `showCountdown` parameter renders a sleek circular countdown ring with live remaining seconds right inside the action button across all styles (including `iosToast`, `materialSingleLine`, `slimLine`, and `expanded`).
  - New `onCountdownComplete` callback fires only when the timer expires naturally (automatically skipped when the user taps the action button, closes, or swipes away).
  - New `dismissOnAction` parameter optionally dismisses the snackbar immediately when the action button is tapped.
  - Added `remainingSeconds` preview parameter to `SnackBarView`.
  - Enabled undo countdown toggle in the example app's Options tab (default on with 5s timer).

## 2.0.0

* **4 New Native Single-Line Styles (Everyday Production Sizes):**
  - `iosToast` — Clean compact iOS-sized single-line toast with subtle frosted blur.
  - `materialSingleLine` — Standard Material 3 single-line snackbar (48px height, inverse surface, inline action).
  - `nativeAlert` — Clean single-line everyday alert (44px height) with subtle tinted fill and hairline border.
  - `slimLine` — Ultra-minimal single-line white bar (42px height) with status dot.
* **Complete Redesign of All 24 Existing Styles:**
  - True `BackdropFilter` blur glassmorphism for `frosted`, `glass`, and `ios`.
  - Automatic contrast adaptation (`isLightColor` / `onColor`) so `SnackBarType.light` is crisp and readable across every style.
  - Authentic 8-bit beveled pixel frame (`PixelBorderPainter`), distressed ink grain (`GrungePainter`), smooth Bezier speech tail (`BubbleTailPainter`), right-to-left halftone fade (`DotPatternPainter`), full-bleed clipped stripes (`StripePainter`), and matching unclipped outer shadow for `diagonal` (`DiagonalShadowPainter`).
  - True content-hugging layout for `compact`, `pill`, and `iconOnly`.
  - Edge-to-edge layout for `banner`.
  - Clean extruded lip for `threeDimensional` (removed duplicated transparent widget tree).
* **8 New Modern Styles (36 Styles Total):**
  - `brutalist`, `cyberpunk`, `dynamicIsland`, `aurora`, `ribbon`, `timeline`, `spotlight`, and `progressBar`.
* **New Features & APIs:**
  - Added `SnackBarView` standalone inline preview widget (no `Overlay` required).
  - Added `showCloseButton`, `showProgressBar`, `timestamp`, and `borderRadius` parameters to `CustomSnackBar.show`.
  - Added `CustomSnackBar.dismissAll()` and `CustomSnackBar.isShowing`.
  - Automatic vertical stacking offset when `replaceExisting: false`.
* **Bug Fixes:**
  - Fixed custom typography parameters (`titleColor`, `messageColor`, `titleFontSize`, `messageFontSize`, `titleFontWeight`, `messageFontWeight`) which were previously ignored by `StyleFactory`.
  - Fixed `actionLabel` / `onActionPressed` support across styles.
  - Replaced dual `Future.delayed` race condition with a single cancelable `Timer` and fixed short-duration auto-dismiss timing.
  - Fixed `Dismissible` losing drag state from `UniqueKey()` inside `build()`.
  - Safe-area-aware top/bottom margins via `MediaQuery.paddingOf(context)`.
  - Upgraded `Icons.auto_awesome_rounded` for `SnackBarType.gradient`.
* **Example App, Icons, Web Build & Docs:**
  - Redesigned example app with a clean monochrome catalog UI, custom Android/Web icons, and `Snackbar Flutter` branding.
  - Upgraded example Android build to Gradle `9.5.0`, AGP `9.1.1`, and Kotlin `2.4.10` / `compilerOptions` DSL.
  - Built web demo into `snackbar/` subfolder.
  - Added high-DPI showcase sheets and real Pixel 7 Pro screenshots to README.
  - Expanded test suite to cover all 36 styles, light contrast, typography overrides, short durations, stacking, actions, and `SnackBarView`.

## 1.0.2

* UI improvements: fixed web demo frame overflow, scrollable demo page, improved overlay context.

## 1.0.1

* Bug fixes: removed unnecessary import, applied Dart formatter, improved static analysis score.

## 1.0.0

* First stable release with 24 styles, custom dismiss directions, typography parameters, custom builder, and interactive web demo.

## 0.0.2

* Added `replaceExisting` parameter and `CustomSnackBar.dismiss()`.

## 0.0.1

* Initial release with 24 snackbar styles and 10 types.
