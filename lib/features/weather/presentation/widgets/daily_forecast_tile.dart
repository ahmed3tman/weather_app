import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/utils/responsive.dart';
import '../../domain/entities/forecast_entity.dart';
import 'weather_icon_mapper.dart';

/// Vertical row/tile for daily forecast items.
class DailyForecastTile extends StatelessWidget {
  final DailyForecastItem day;

  const DailyForecastTile({super.key, required this.day});

  @override
  Widget build(BuildContext context) {
    String weekday = '';
    try {
      final date = DateTime.parse(day.date);
      final langCode = Localizations.localeOf(context).languageCode;
      weekday = DateFormat('EEEE', langCode).format(date);
    } catch (_) {
      weekday = day.date;
    }

    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: context.scale(24),
        vertical: context.scale(8),
      ),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white10),
        ),
        padding: EdgeInsets.symmetric(
          horizontal: context.scale(16),
          vertical: context.scale(16),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              flex: 3,
              child: Text(
                weekday,
                style: TextStyle(
                  fontSize: context.scale(16),
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
            Expanded(
              flex: 2,
              child: Row(
                children: [
                  WeatherIconMapper(
                    iconUrl: day.conditionIcon,
                    conditionText: day.conditionText,
                    size: context.scale(32),
                  ),
                  SizedBox(width: context.scale(8)),
                  Expanded(
                    child: Text(
                      day.conditionText,
                      style: TextStyle(
                        fontSize: context.scale(12),
                        color: Colors.white70,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 2,
              child: Text(
                '${day.maxTempC.round()}° / ${day.minTempC.round()}°',
                style: TextStyle(
                  fontSize: context.scale(15),
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.end,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
