import 'dart:convert';
import 'package:caffeine_tracker/models/brew_log_entry.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:caffeine_tracker/main.dart';

void main() {
  final mockEntry = BrewLogEntry(
    name: 'Mockaccino',
    icon: Icons.coffee,
    timestamp: DateTime.now(),
    caffeineLevel: 2,
  );

  // Don't mock the shared preferences for the add test
  group('Add new brew log entry', () {
    testWidgets('Add new brew log entry via Floating Action Button', (
      WidgetTester tester,
    ) async {
      SharedPreferences.setMockInitialValues({});
      await tester.pumpWidget(const BrewLogApp());
      await tester.pumpAndSettle();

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
  });

  group('Tests with mock data', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({
        'brew_log_entries': [jsonEncode(mockEntry.toJson())],
      });
    });

    testWidgets('BrewLog app smoke test', (WidgetTester tester) async {
      // Build our app and trigger a frame.
      await tester.pumpWidget(const BrewLogApp());

      // Wait for the data to load from shared preferences.
      await tester.pumpAndSettle();

      // Verify that the title is present.
      expect(find.text('BrewLog'), findsAtLeast(1));

      // Verify that our mocked coffee type is present.
      expect(find.text('Mockaccino'), findsOneWidget);
      expect(find.text('Latte'), findsNothing);
      expect(find.text('Mocha'), findsNothing);
    });

    testWidgets('Caffeine level is displayed correctly with coffee bean images',
        (WidgetTester tester) async {
      await tester.pumpWidget(const BrewLogApp());
      await tester.pumpAndSettle();

      // Find the Mockaccino entry
      final mockaccinoFinder = find.widgetWithText(Card, 'Mockaccino');
      expect(mockaccinoFinder, findsOneWidget);

      final mockaccinoCard = tester.widget(mockaccinoFinder);
      final caffeineImagesFinder = find.descendant(
        of: find.byWidget(mockaccinoCard),
        matching: find.image(const AssetImage('assets/images/coffee_bean.png')),
      );

      expect(caffeineImagesFinder, findsNWidgets(2));
    });
  });
}
