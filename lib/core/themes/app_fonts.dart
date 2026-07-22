import 'package:flutter/material.dart';

/// Module defining font family names and custom weights for application typography.
class AppFonts {
  /// Custom Arabic font family registered in pubspec.yaml.
  static const String arabicFontFamily = 'Cairo';

  // --------------------------------------------------------------------------
  // Font Weights (Cairo weights 200 through 900)
  // --------------------------------------------------------------------------
  /// Extra Light font weight (w200 - Cairo-ExtraLight)
  static const FontWeight extraLight = FontWeight.w200;

  /// Light font weight (w300 - Cairo-Light)
  static const FontWeight light = FontWeight.w300;

  /// Regular font weight (w400 - Cairo-Regular)
  static const FontWeight regular = FontWeight.w400;

  /// Medium font weight (w500 - Cairo-Medium)
  static const FontWeight medium = FontWeight.w500;

  /// SemiBold font weight (w600 - Cairo-SemiBold)
  static const FontWeight semiBold = FontWeight.w600;

  /// Bold font weight (w700 - Cairo-Bold)
  static const FontWeight bold = FontWeight.w700;

  /// ExtraBold font weight (w800 - Cairo-ExtraBold)
  static const FontWeight extraBold = FontWeight.w800;

  /// Black font weight (w900 - Cairo-Black)
  static const FontWeight black = FontWeight.w900;

  /// Default primary font family used across the application.
  static const String defaultFontFamily = 'Cairo';

  /// Returns 'Cairo' for all languages to maintain consistent custom font design.
  static String getFontFamily([String? languageCode]) {
    return defaultFontFamily;
  }
}
