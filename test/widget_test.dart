// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_body_health_calculator_app/main.dart';
import 'package:flutter_body_health_calculator_app/views/home_ui.dart';
import 'package:flutter_body_health_calculator_app/views/splash_screen_ui.dart';

void main() {
  testWidgets('Home screen is shown when the app starts', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const FlutterBodyHealthCalculator());

    expect(find.byType(HomeUi), findsOneWidget);
  });

  testWidgets('Splash screen shows the logo, title, and progress indicator', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: SplashScreenUi()));

    expect(find.byType(Image), findsOneWidget);
    expect(find.text('Body Health Calculator'), findsOneWidget);
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });
}
