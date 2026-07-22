import 'package:flutter/material.dart';
import '../../../../core/themes/app_colors.dart';

/// Helper widget to map condition text or API icon URL to localized, beautiful icons.
class WeatherIconMapper extends StatelessWidget {
  final String iconUrl;
  final String conditionText;
  final double size;

  const WeatherIconMapper({
    super.key,
    required this.iconUrl,
    required this.conditionText,
    this.size = 64.0,
  });

  @override
  Widget build(BuildContext context) {
    final text = conditionText.toLowerCase();

    // Map weather conditions to modern Material Design/Cupertino styled symbols
    IconData iconData = Icons.wb_sunny;
    Color iconColor = AppColors.accentYellow;

    if (text.contains('cloudy') || text.contains('overcast') || text.contains('mist')) {
      iconData = Icons.cloud;
      iconColor = Colors.grey[200]!;
    } else if (text.contains('rain') || text.contains('drizzle') || text.contains('shower')) {
      iconData = Icons.thunderstorm;
      iconColor = Colors.lightBlueAccent;
    } else if (text.contains('snow') || text.contains('sleet') || text.contains('ice')) {
      iconData = Icons.ac_unit;
      iconColor = Colors.white;
    } else if (text.contains('thunder') || text.contains('storm')) {
      iconData = Icons.flash_on;
      iconColor = AppColors.accentYellow;
    } else {
      iconData = Icons.wb_sunny;
      iconColor = AppColors.accentYellow;
    }

    return Icon(
      iconData,
      color: iconColor,
      size: size,
    );
  }
}
