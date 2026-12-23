import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:snackbar_flutter/snackbar_flutter.dart';

void main() {
  Widget wrapWithButton({
    required VoidCallback onPressed,
    String label = 'Show Snackbar',
  }) {
    return MaterialApp(
      home: Scaffold(
        body: Builder(
          builder: (context) =>
              ElevatedButton(onPressed: onPressed, child: Text(label)),
        ),
      ),
    );
  }

  group('CustomSnackBar overlay tests', () {
    testWidgets('Shows every single SnackBarStyle without throwing', (
      WidgetTester tester,
    ) async {
      for (final style in SnackBarStyle.values) {
        await tester.pumpWidget(
          MaterialApp(
            home: Scaffold(
              body: Builder(
                builder: (context) => ElevatedButton(
                  onPressed: () {
                    CustomSnackBar.show(
                      context: context,
                      title: 'Title ${style.name}',
                      message: 'Testing ${style.name}',
                      style: style,
                      type: SnackBarType.success,
                      actionLabel: 'UNDO',
                      onActionPressed: () {},
                      showCloseButton: true,
                      showProgressBar: true,
                      timestamp: 'now',
                    );
                  },
                  child: const Text('Trigger'),
                ),
              ),
            ),
          ),
        );

        await tester.tap(find.text('Trigger'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 420));

        if (style != SnackBarStyle.iconOnly) {
          expect(find.text('Testing ${style.name}'), findsOneWidget);
        }

        CustomSnackBar.dismissAll();
        await tester.pump();
      }
    });

    testWidgets('Renders readable light type without error', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () {
                  CustomSnackBar.show(
                    context: context,
                    message: 'Light notification',
                    type: SnackBarType.light,
                    style: SnackBarStyle.classic,
                  );
                },
                child: const Text('Show Light'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Show Light'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 420));

      expect(find.text('Light notification'), findsOneWidget);
      CustomSnackBar.dismissAll();
      await tester.pump();
    });

    testWidgets('Applies custom title & message typography overrides', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () {
                  CustomSnackBar.show(
                    context: context,
                    title: 'Styled Title',
                    message: 'Styled Message',
                    style: SnackBarStyle.minimal,
                    titleColor: const Color(0xFFFF0055),
                    messageColor: const Color(0xFF0055FF),
                    titleFontSize: 19,
                    messageFontSize: 15,
                    titleFontWeight: FontWeight.w900,
                    messageFontWeight: FontWeight.w600,
                  );
                },
                child: const Text('Show Styled'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Show Styled'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 420));

      final titleWidget = tester.widget<Text>(find.text('Styled Title'));
      final messageWidget = tester.widget<Text>(find.text('Styled Message'));

      expect(titleWidget.style?.color, const Color(0xFFFF0055));
      expect(titleWidget.style?.fontSize, 19);
      expect(titleWidget.style?.fontWeight, FontWeight.w900);
      expect(messageWidget.style?.color, const Color(0xFF0055FF));
      expect(messageWidget.style?.fontSize, 15);
      expect(messageWidget.style?.fontWeight, FontWeight.w600);

      CustomSnackBar.dismissAll();
      await tester.pump();
    });

    testWidgets('Auto-dismisses after duration including short durations', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () {
                  CustomSnackBar.show(
                    context: context,
                    message: 'Quick message',
                    duration: const Duration(milliseconds: 300),
                  );
                },
                child: const Text('Show'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Show'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 100));
      expect(find.text('Quick message'), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 400));
      await tester.pumpAndSettle();
      expect(find.text('Quick message'), findsNothing);
    });

    testWidgets('Supports multiple stacked snackbars and dismissAll', (
      WidgetTester tester,
    ) async {
      int count = 0;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () {
                  count++;
                  CustomSnackBar.show(
                    context: context,
                    message: 'Message #$count',
                    replaceExisting: false,
                  );
                },
                child: const Text('Push'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Push'));
      await tester.pump();
      await tester.tap(find.text('Push'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 420));

      expect(find.text('Message #1'), findsOneWidget);
      expect(find.text('Message #2'), findsOneWidget);
      expect(CustomSnackBar.isShowing, isTrue);

      CustomSnackBar.dismissAll();
      await tester.pump();

      expect(find.text('Message #1'), findsNothing);
      expect(find.text('Message #2'), findsNothing);
      expect(CustomSnackBar.isShowing, isFalse);
    });

    testWidgets('Shows top position banner cleanly', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () {
                  CustomSnackBar.show(
                    context: context,
                    message: 'Top Banner',
                    style: SnackBarStyle.banner,
                    position: SnackBarPosition.top,
                  );
                },
                child: const Text('Show Banner'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Show Banner'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 420));
      expect(find.text('Top Banner'), findsOneWidget);
      CustomSnackBar.dismissAll();
      await tester.pump();
    });

    testWidgets('Action callback fires when tapped', (
      WidgetTester tester,
    ) async {
      bool tapped = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () {
                  CustomSnackBar.show(
                    context: context,
                    message: 'Item archived',
                    style: SnackBarStyle.progressBar,
                    actionLabel: 'UNDO',
                    onActionPressed: () => tapped = true,
                  );
                },
                child: const Text('Archive'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Archive'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 420));

      await tester.tap(find.text('UNDO'));
      expect(tapped, isTrue);

      CustomSnackBar.dismissAll();
      await tester.pump();
    });

    testWidgets('Undo countdown renders and skips completion on tap', (
      WidgetTester tester,
    ) async {
      bool undone = false;
      bool expired = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () {
                  CustomSnackBar.show(
                    context: context,
                    message: 'Email deleted',
                    style: SnackBarStyle.materialSingleLine,
                    duration: const Duration(seconds: 5),
                    actionLabel: 'UNDO',
                    showCountdown: true,
                    dismissOnAction: true,
                    onActionPressed: () => undone = true,
                    onCountdownComplete: () => expired = true,
                  );
                },
                child: const Text('Delete'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Delete'));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));

      expect(find.byType(CircularProgressIndicator), findsOneWidget);
      expect(find.text('5'), findsOneWidget);

      await tester.tap(find.text('UNDO'));
      await tester.pumpAndSettle();

      expect(undone, isTrue);
      expect(expired, isFalse);
      expect(find.text('Email deleted'), findsNothing);
    });

    testWidgets('onCountdownComplete fires when timer expires naturally', (
      WidgetTester tester,
    ) async {
      bool expired = false;
      await tester.pumpWidget(
        MaterialApp(
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () {
                  CustomSnackBar.show(
                    context: context,
                    message: 'Removing item',
                    style: SnackBarStyle.iosToast,
                    duration: const Duration(seconds: 2),
                    actionLabel: 'Undo',
                    showCountdown: true,
                    onCountdownComplete: () => expired = true,
                  );
                },
                child: const Text('Remove'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Remove'));
      await tester.pump();
      await tester.pump(const Duration(seconds: 2));
      await tester.pumpAndSettle();

      expect(expired, isTrue);
    });

    testWidgets('SnackBarView renders inline without Overlay', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: Center(
              child: SnackBarView(
                title: 'Inline Title',
                message: 'Inline preview works!',
                type: SnackBarType.primary,
                style: SnackBarStyle.aurora,
              ),
            ),
          ),
        ),
      );

      expect(find.text('Inline Title'), findsOneWidget);
      expect(find.text('Inline preview works!'), findsOneWidget);
    });

    testWidgets('wrapWithButton sanity helper', (WidgetTester tester) async {
      await tester.pumpWidget(wrapWithButton(onPressed: () {}));
      expect(find.text('Show Snackbar'), findsOneWidget);
    });
  });

  group('Enum coverage tests', () {
    test('All 10 SnackBarType values exist', () {
      expect(SnackBarType.values.length, equals(10));
    });

    test('All 36 SnackBarStyle values exist', () {
      expect(SnackBarStyle.values.length, equals(36));
      expect(SnackBarStyle.values, contains(SnackBarStyle.brutalist));
      expect(SnackBarStyle.values, contains(SnackBarStyle.cyberpunk));
      expect(SnackBarStyle.values, contains(SnackBarStyle.dynamicIsland));
      expect(SnackBarStyle.values, contains(SnackBarStyle.aurora));
      expect(SnackBarStyle.values, contains(SnackBarStyle.ribbon));
      expect(SnackBarStyle.values, contains(SnackBarStyle.timeline));
      expect(SnackBarStyle.values, contains(SnackBarStyle.spotlight));
      expect(SnackBarStyle.values, contains(SnackBarStyle.progressBar));
      expect(SnackBarStyle.values, contains(SnackBarStyle.iosToast));
      expect(SnackBarStyle.values, contains(SnackBarStyle.materialSingleLine));
      expect(SnackBarStyle.values, contains(SnackBarStyle.nativeAlert));
      expect(SnackBarStyle.values, contains(SnackBarStyle.slimLine));
    });

    test('All SnackBarPosition values exist', () {
      expect(SnackBarPosition.values.length, equals(2));
    });
  });
}
