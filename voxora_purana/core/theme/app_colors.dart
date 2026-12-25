import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Backgrounds
  static const Color background = Color(0xFF060B1A);
  static const Color surface = Color(0xFF0B1226);
  static const Color surfaceHigh = Color(0xFF111A33);

  // Glass
  static const Color glassFill = Color(0x0FFFFFFF); // ~6% white
  static const Color glassFillStrong = Color(0x1AFFFFFF); // ~10% white
  static const Color glassBorder = Color(0x1FFFFFFF); // ~12% white

  // Brand
  static const Color blue = Color(0xFF2E6BFF);
  static const Color violet = Color(0xFF8B5CF6);
  static const Color cyan = Color(0xFF22D3EE);
  static const Color pink = Color(0xFFE879F9);

  // Text
  static const Color textPrimary = Color(0xFFF1F5F9);
  static const Color textMuted = Color(0xFF94A3B8);

  // Status
  static const Color success = Color(0xFF34D399);
  static const Color warning = Color(0xFFFBBF24);
  static const Color error = Color(0xFFFB7185);

  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [blue, violet],
  );

  static const LinearGradient pitchGradient = LinearGradient(
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
    colors: [blue, violet, pink],
  );

  /// Maps a normalized pitch (0.0 = low, 1.0 = high) to a trail color.
  static Color pitchColor(double t) {
    final v = t.clamp(0.0, 1.0);
    if (v < 0.5) {
      return Color.lerp(blue, violet, v * 2)!;
    }
    return Color.lerp(violet, pink, (v - 0.5) * 2)!;
  }
}