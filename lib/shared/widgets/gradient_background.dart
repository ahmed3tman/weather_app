import 'package:flutter/material.dart';
import '../../core/themes/app_colors.dart';

/// Reusable gradient background covering the screen using current theme options.
class GradientBackground extends StatelessWidget {
  final Widget child;

  const GradientBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: isDark
              ? [AppColors.gradientTopDark, AppColors.gradientBottomDark]
              : [AppColors.gradientTopLight, AppColors.gradientBottomLight],
        ),
      ),
      child: child,
    );
  }
}
