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
  static const Color backgroundGrayLight = Color.fromARGB(255, 243, 243, 243);
  static const Color backgroundBlue = Color.fromARGB(255, 205, 224, 255);

  static const Color textPrimaryLight = black;
  static const Color textPrimaryDark = white;

  // Warna tambahan dari desain Menunggu Pembayaran & Pembayaran Berhasil
  static const Color royalBlue = Color(0xFF1D61E7);
  static const Color royalBlueHover = Color(0xFF1652C7);
  static const Color softBlueBg = Color(0xFFEEF4FF);
  static const Color softBlueBorder = Color(0xFFD6E4FF);

  static const Color surfaceGray = Color(0xFFF5F6FA);
  static const Color canvasBg = Color(0xFFEAEEF3);

  // Warna Status Sukses (Pembayaran Berhasil)
  static const Color successPrimary = Color(0xFF10B981);
  static const Color successDark = Color(0xFF059669);
  static const Color successSoftBg = Color(0xFFECFDF5);
  static const Color successSoftBorder = Color(0xFFA7F3D0);
  static const Color successBadgeBg = Color(0xFFD1FAE5);
  static const Color successTextDark = Color(0xFF065F46);

  // Warna Status Pending / Peringatan (Menunggu Pembayaran)
  static const Color warningPrimary = Color(0xFFF59E0B);
  static const Color warningSoftBg = Color(0xFFFEF3C7);
  static const Color warningTextDark = Color(0xFFB45309);
}

/// Konfigurasi Gradient (Linear Gradient)
const LinearGradient primaryGradient = LinearGradient(
  colors: [AppColors.gradientStart, AppColors.gradientEnd],
  begin: Alignment.topLeft,
  end: Alignment.bottomRight,
);
