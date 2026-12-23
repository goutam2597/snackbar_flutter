import 'package:flutter_test/flutter_test.dart';
import 'package:snackbar_example/main.dart';

void main() {
  testWidgets('Example app renders catalog header', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Snackbar Flutter'), findsOneWidget);
    expect(find.text('2.1.0'), findsOneWidget);
  });
}
