// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart'; // Import material for Icons.add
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

  testWidgets('Add new brew log entry via Floating Action Button', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const BrewLogApp());

    // Tap the FloatingActionButton to open the bottom sheet
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle(); // Wait for the bottom sheet to animate in

    // Verify that the TextField and Add button are present
    expect(find.byType(TextField), findsOneWidget);
    expect(find.text('Add'), findsOneWidget);

    // Enter text into the TextField
    await tester.enterText(find.byType(TextField), 'Cappuccino');
    await tester.pump();

    // Tap the 'Add' button
    await tester.tap(find.text('Add'));
    await tester
        .pumpAndSettle(); // Wait for the bottom sheet to close and list to update

    // Verify that the new entry is in the list
    expect(find.text('Cappuccino'), findsOneWidget);
  });

  testWidgets('Caffeine level is displayed correctly with coffee bean images', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const BrewLogApp());

    // Find the Espresso entry
    final espressoFinder = find.widgetWithText(Card, 'Espresso');
    expect(espressoFinder, findsOneWidget);

    // Get the caffeine level for Espresso (hardcoded to 4 in home_page.dart)
    // and verify the number of coffee bean images.
    // We need to find the Image.asset widgets within the Espresso's card.
    final espressoCard = tester.widget(espressoFinder);
    final caffeineImagesFinder = find.descendant(
      of: find.byWidget(espressoCard),
      matching: find.image(const AssetImage('assets/images/coffee_bean.png')),
    );

    expect(caffeineImagesFinder, findsNWidgets(4));

    // Find the Latte entry
    final latteFinder = find.widgetWithText(Card, 'Latte');
    expect(latteFinder, findsOneWidget);

    // Get the caffeine level for Latte (hardcoded to 3 in home_page.dart)
    final latteCard = tester.widget(latteFinder);
    final latteCaffeineImagesFinder = find.descendant(
      of: find.byWidget(latteCard),
      matching: find.image(const AssetImage('assets/images/coffee_bean.png')),
    );
    expect(latteCaffeineImagesFinder, findsNWidgets(3));
  });
}
