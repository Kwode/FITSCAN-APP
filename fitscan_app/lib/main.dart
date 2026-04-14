import 'package:flutter/material.dart';
import 'screens/welcome_screen.dart';
import 'screens/main_layout.dart';

void main() async {
  runApp(const FitScanApp());
}

class FitScanApp extends StatelessWidget {
  const FitScanApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FitScan AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF10B981),
          primary: const Color(0xFF10B981),
        ),
        // Note: Ensure you have the Inter font added to your pubspec.yaml
        // or it will fallback to the system default.
        fontFamily: 'Inter',
      ),
      home: WelcomeScreen()
    );
  }
}