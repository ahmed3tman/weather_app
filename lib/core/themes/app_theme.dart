import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_fonts.dart';

/// Central theme provider generating Light and Dark themes.
class AppTheme {
  static ThemeData get lightTheme => getLightTheme();
  static ThemeData get darkTheme => getDarkTheme();

  static ThemeData getLightTheme([String languageCode = 'en']) {
    const fontFamily = AppFonts.defaultFontFamily;
    final baseTextTheme = ThemeData.light().textTheme.apply(fontFamily: fontFamily);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.light,
      fontFamily: fontFamily,
      primaryColor: AppColors.gradientBottomLight,
      scaffoldBackgroundColor: Colors.transparent,
      textTheme: baseTextTheme.apply(
        bodyColor: AppColors.textPrimaryLight,
        displayColor: AppColors.textPrimaryLight,
      ),
      cardTheme: CardThemeData(
        color: AppColors.cardLightBackground,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: Colors.white24, width: 1),
        ),
      ),
    );
  }

  static ThemeData getDarkTheme([String languageCode = 'en']) {
    const fontFamily = AppFonts.defaultFontFamily;
    final baseTextTheme = ThemeData.dark().textTheme.apply(fontFamily: fontFamily);

    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      fontFamily: fontFamily,
      primaryColor: AppColors.gradientBottomDark,
      scaffoldBackgroundColor: Colors.transparent,
      textTheme: baseTextTheme.apply(
        bodyColor: AppColors.textPrimaryDark,
        displayColor: AppColors.textPrimaryDark,
      ),
      cardTheme: CardThemeData(
        color: AppColors.cardDarkBackground,
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(24),
          side: const BorderSide(color: Colors.white12, width: 1),
        ),
      ),
    );
  }
}
