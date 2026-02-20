// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:caffeine_tracker/main.dart';

void main() {
  testWidgets('BrewLog app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const BrewLogApp());

    // Verify that the title is present.
    expect(find.text('BrewLog'), findsAtLeast(1));

    // Verify that our hardcoded coffee types are present.
    expect(find.text('Espresso'), findsOneWidget);
    expect(find.text('Latte'), findsOneWidget);
    expect(find.text('Mocha'), findsOneWidget);
  });
}
