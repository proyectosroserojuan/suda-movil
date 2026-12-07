
import 'package:flutter/material.dart';

class AppColors {
  // Identidad principal SUDA
  static const Color navy = Color(0xFF050050);
  static const Color primary = Color(0xFF2A5298);
  static const Color primaryLight = Color(0xFFE8EEF8);
  static const Color primaryDark = Color(0xFF1E3C72);

  // Fondos
  static const Color background = Color(0xFFF4F6F9);
  static const Color surface = Color(0xFFFFFFFF);

  // Textos
  static const Color textPrimary = Color(0xFF2C3E50);
  static const Color textSecondary = Color(0xFF64748B);

  // Colores secundarios
  static const Color info = Color(0xFF2980B9);
  static const Color success = Color(0xFF44BB44);
  static const Color warning = Color(0xFFF59E0B);
  static const Color error = Color(0xFFDC2626);

  // Bordes y elementos neutros
  static const Color border = Color(0xFFDDDDDD);
  static const Color neutral = Color(0xFF34495E);

  // Degradado corporativo
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      primary,
      primaryDark,
    ],
  );

  static const LinearGradient brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [
      navy,
      primary,
      Colors.white,
    ],
  );
}
