// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_body_health_calculator_app/views/home_ui.dart';
import 'package:flutter_body_health_calculator_app/views/splash_screen_ui.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const FlutterBodyHealthCalculator());
}

class FlutterBodyHealthCalculator extends StatelessWidget {
  const FlutterBodyHealthCalculator({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        textTheme: GoogleFonts.kanitTextTheme(),
      ),
      home: const SplashScreenUi(),
    );
  }
}
