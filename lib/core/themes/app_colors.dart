import 'package:flutter/material.dart';

/// Centralized application color palette definitions.
class AppColors {
  // Linear Gradient Colors
  static const Color gradientTopLight = Color(0xFF81D4FA); // Light Blue (~#4FC3F7 variant)
  static const Color gradientBottomLight = Color(0xFF1565C0); // Deeper Blue

  static const Color gradientTopDark = Color(0xFF263238); // Blue Grey Dark
  static const Color gradientBottomDark = Color(0xFF0D47A1); // Deep Navy

  // Dark Theme Card Background
  static const Color cardDarkBackground = Color(0xFF0E1420); // Navy dark/black card
  static const Color cardLightBackground = Color(0x33FFFFFF); // Glassmorphism white card

  // Highlight Accent
  static const Color accentYellow = Color(0xFFFFD54F); // Vibrant Yellow for Sun / Lightning

  // Light/Dark text colors
  static const Color textPrimaryLight = Colors.white;
  static const Color textSecondaryLight = Color(0xE0F5F5F5);

  static const Color textPrimaryDark = Colors.white;
  static const Color textSecondaryDark = Color(0xB3FFFFFF);
}
