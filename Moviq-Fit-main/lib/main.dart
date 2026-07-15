import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

// Colors copied 1:1 from the original app's CSS custom properties (:root)
class AppColors {
  static const bg0 = Color(0xFF15161A);
  static const bg1 = Color(0xFF1E2024);
  static const bg2 = Color(0xFF26282D);
  static const line = Color(0xFF34363B);
  static const chalk = Color(0xFFEDEAE2);
  static const chalkDim = Color(0xFF9B9A93);
  static const plate = Color(0xFFD9A431);
  static const plateDim = Color(0xFF4A3D1E);
  static const rust = Color(0xFFC0553F);
  static const rustDim = Color(0xFF4A2A20);
  static const bodyGreenBg = Color(0xFF20342B);
  static const bodyGreenFg = Color(0xFF5FB98C);
}

void main() {
  runApp(const MoviQApp());
}

class MoviQApp extends StatelessWidget {
  const MoviQApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'moviQ',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.bg0,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.plate,
          brightness: Brightness.dark,
          surface: AppColors.bg0,
        ),
        fontFamily: 'Roboto',
      ),
      home: const HomeScreen(),
    );
  }
}
