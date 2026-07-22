import 'package:flutter/widgets.dart';

/// Helper extension on BuildContext to fetch responsive screen sizes and factors.
extension ResponsiveExtension on BuildContext {
  double get screenWidth => MediaQuery.of(this).size.width;
  double get screenHeight => MediaQuery.of(this).size.height;

  bool get isTablet => screenWidth >= 600;

  double get scaleFactor {
    if (isTablet) {
      return 1.2;
    }
    if (screenWidth < 360) {
      return 0.85; // Small mobile screens
    }
    return 1.0; // Standard mobile
  }

  double scale(double value) => value * scaleFactor;
}
