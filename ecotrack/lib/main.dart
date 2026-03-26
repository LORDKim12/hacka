import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const EcoTrackApp());
}

class EcoTrackApp extends StatelessWidget {
  const EcoTrackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EcoTrack',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Inter', // Assuming Inter or similar sans-serif font
        scaffoldBackgroundColor: const Color(0xFFF7F9F8),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF327C36),
          primary: const Color(0xFF327C36),
        ),
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}
