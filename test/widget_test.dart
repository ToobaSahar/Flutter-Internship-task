import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:taskapp/pages/login_screen.dart';
import 'package:taskapp/pages/dashboard_screen.dart';
import 'package:taskapp/pages/page2.dart';
import 'package:taskapp/pages/page3.dart';
import 'package:taskapp/pages/page4.dart';

void main() {
  // Smoke test for LoginScreen
  testWidgets('LoginScreen renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: LoginScreen(),
    ));

    expect(find.byType(LoginScreen), findsOneWidget);
    expect(find.textContaining('Google'), findsOneWidget); // Adjust if you use a different label
  });

  // Smoke test for DashboardScreen
  testWidgets('DashboardScreen renders and shows BottomNavigationBar', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: DashboardScreen(),
    ));

    expect(find.byType(DashboardScreen), findsOneWidget);
    expect(find.byType(BottomNavigationBar), findsOneWidget);
    expect(find.byIcon(Icons.article), findsOneWidget); // Posts tab icon
  });

  // Static Pages render test
  testWidgets('Page2Screen renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Page2Screen(),
    ));
    expect(find.textContaining('Page 2'), findsOneWidget);
  });

  testWidgets('Page3Screen renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Page3Screen(),
    ));
    expect(find.textContaining('Page 3'), findsOneWidget);
  });

  testWidgets('Page4Screen renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Page4Screen(),
    ));
    expect(find.textContaining('Page 4'), findsOneWidget);
  });
}
