import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  static const Color gradientStart = Color(0xFF54AEE1);
  static const Color gradientEnd = Color(0xFF214FC3);

  static const Color primary = Color(0xFF316CCD);

  static const Color textGray = Color(0xFF7D7D7D);

  static const Color strokePrimary = Color(0xFFE2E2E2);

  static const Color white = Color(0xFFFFFFFF);
  static const Color black = Color(0xFF292929);

  static const Color backgroundLight = white;
  static const Color backgroundDark = black;
  static const Color backgroundGray = Color.fromARGB(255, 237, 237, 237);

  static const Color textPrimaryLight = black;
  static const Color textPrimaryDark = white;
}

/// Konfigurasi Gradient (Linear Gradient)
const LinearGradient primaryGradient = LinearGradient(
  colors: [AppColors.gradientStart, AppColors.gradientEnd],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);
