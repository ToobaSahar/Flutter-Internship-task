import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:cleaner/pages/Screen1.dart'; // update with actual path
import 'package:cleaner/pages/Screen2.dart'; // update with actual path
import 'package:cleaner/pages/Screen3.dart'; // update with actual path

void main() {
  // Smoke test for WelcomePage
  testWidgets('WelcomePage renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: WelcomePage(),
    ));
    expect(find.byType(WelcomePage), findsOneWidget);
    expect(find.text("Welcome"), findsOneWidget); // update text if needed
  });

  // Smoke test for StorageBoostPage
  testWidgets('StorageBoostPage renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: StorageBoostPage(),
    ));
    expect(find.byType(StorageBoostPage), findsOneWidget);
    expect(find.text("Storage Boost"), findsOneWidget); // update text if needed
  });

  // Smoke test for EliminateDuplicatesPage
  testWidgets('EliminateDuplicatesPage renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: EliminateDuplicatesPage(),
    ));
    expect(find.byType(EliminateDuplicatesPage), findsOneWidget);
    expect(find.text("Eliminate Duplicates"), findsOneWidget); // update text if needed
  });

  // Navigation test from StorageBoostPage to EliminateDuplicatesPage
  testWidgets('Next button navigates to EliminateDuplicatesPage from StorageBoostPage', (WidgetTester tester) async {
    await tester.pumpWidget(MaterialApp(
      home: StorageBoostPage(),
    ));

    // Tap on the "Next" button
    await tester.tap(find.text('Next')); // Make sure the button is labeled 'Next'
    await tester.pumpAndSettle(); // wait for animation/navigation

    // Expect EliminateDuplicatesPage to appear
    expect(find.byType(EliminateDuplicatesPage), findsOneWidget);
    expect(find.text("Eliminate Duplicates"), findsOneWidget); // update text if needed
  });
}
