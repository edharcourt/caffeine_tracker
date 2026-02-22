import 'dart:convert';
import 'package:caffeine_tracker/models/brew_log_entry.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:caffeine_tracker/main.dart';

void main() {
  const coffeeBeanAsset = 'assets/images/coffee_bean.png';
  const caffeineStructureAsset = 'assets/images/Caffeine_structure.svg';

  final mockPngEntry = BrewLogEntry(
    name: 'Mockaccino',
    imageAsset: coffeeBeanAsset,
    timestamp: DateTime.now(),
    caffeineLevel: 2,
  );

  final mockSvgEntry = BrewLogEntry(
    name: 'Sparkling Water',
    imageAsset: caffeineStructureAsset,
    timestamp: DateTime.now(),
    caffeineLevel: 3,
  );

  group('Add new brew log entry', () {
    testWidgets('Add new brew log entry via Floating Action Button',
        (WidgetTester tester) async {
      SharedPreferences.setMockInitialValues({});
      await tester.pumpWidget(const BrewLogApp());
      await tester.pumpAndSettle();

      await tester.tap(find.byIcon(Icons.add));
      await tester.pumpAndSettle();

      expect(find.byType(TextField), findsOneWidget);
      expect(find.text('Add'), findsOneWidget);
      expect(find.text('Coffee Cup'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'Red Bull');
      await tester.pump();

      // Select the 'Caffeine' symbol
      await tester.tap(find.text('Caffeine'));
      await tester.pump();

      await tester.tap(find.text('Add'));
      await tester.pumpAndSettle();

      expect(find.text('Red Bull'), findsOneWidget);
      // Check that the SVG is now displayed in the list
      expect(find.byType(SvgPicture), findsWidgets);
    });
  });

  group('Tests with mock data', () {
    setUp(() {
      SharedPreferences.setMockInitialValues({
        'brew_log_entries': [
          jsonEncode(mockPngEntry.toJson()),
          jsonEncode(mockSvgEntry.toJson()),
        ],
      });
    });

    testWidgets('BrewLog app smoke test', (WidgetTester tester) async {
      await tester.pumpWidget(const BrewLogApp());
      await tester.pumpAndSettle();

      expect(find.text('BrewLog'), findsAtLeast(1));
      expect(find.text('Mockaccino'), findsOneWidget);
      expect(find.text('Sparkling Water'), findsOneWidget);
    });

    testWidgets(
        'Caffeine level is displayed correctly with coffee cup icons',
        (WidgetTester tester) async {
      await tester.pumpWidget(const BrewLogApp());
      await tester.pumpAndSettle();

      final mockaccinoFinder = find.widgetWithText(Card, 'Mockaccino');
      expect(mockaccinoFinder, findsOneWidget);

      final mockaccinoCard = tester.widget(mockaccinoFinder);
      final caffeineImagesFinder = find.descendant(
        of: find.byWidget(mockaccinoCard),
        matching: find.byIcon(Icons.coffee),
      );

      // 1 for the leading image, 2 for the caffeine level
      expect(caffeineImagesFinder, findsNWidgets(1 + 2));
    });

    testWidgets(
        'Caffeine level is displayed correctly with caffeine .svg images',
        (WidgetTester tester) async {
      await tester.pumpWidget(const BrewLogApp());
      await tester.pumpAndSettle();

      final svgFinder = find.widgetWithText(Card, 'Sparkling Water');
      expect(svgFinder, findsOneWidget);

      final svgCard = tester.widget(svgFinder);
      final caffeineImagesFinder = find.descendant(
        of: find.byWidget(svgCard),
        matching: find.byType(SvgPicture),
      );

      // 1 for the leading image, 3 for the caffeine level
      expect(caffeineImagesFinder, findsNWidgets(1 + 3));
    });
  });
}
