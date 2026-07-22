import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:weather_app/l10n/app_localizations.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../shared/widgets/shimmer_loading.dart';
import '../../domain/entities/forecast_entity.dart';
import 'weather_icon_mapper.dart';

/// Horizontal list showcasing hourly forecasts for today.
class HourlyForecastList extends StatelessWidget {
  final List<HourlyForecastItem>? hours;
  final bool isLoading;

  const HourlyForecastList({
    super.key,
    this.hours,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final langCode = Localizations.localeOf(context).languageCode;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Static header title stays visible!
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: context.scale(24),
            vertical: context.scale(8),
          ),
          child: Text(
            l10n.hourlyForecast,
            style: TextStyle(
              fontSize: context.scale(18),
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        SizedBox(
          height: context.scale(130),
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: isLoading ? const NeverScrollableScrollPhysics() : null,
            padding: EdgeInsets.symmetric(horizontal: context.scale(16)),
            itemCount: (isLoading || hours == null)
                ? 5
                : (hours!.length > 24 ? 24 : hours!.length),
            itemBuilder: (context, index) {
              if (isLoading || hours == null) {
                return Container(
                  width: context.scale(70),
                  margin: EdgeInsets.symmetric(horizontal: context.scale(8)),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white10),
                  ),
                  padding: EdgeInsets.symmetric(vertical: context.scale(12)),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      ShimmerLoading(
                        width: context.scale(35),
                        height: context.scale(12),
                        borderRadius: 6,
                      ),
                      ShimmerLoading(
                        width: context.scale(32),
                        height: context.scale(32),
                        borderRadius: 16,
                      ),
                      ShimmerLoading(
                        width: context.scale(30),
                        height: context.scale(14),
                        borderRadius: 7,
                      ),
                    ],
                  ),
                );
              }

              final hr = hours![index];
              String timeStr = '';
              try {
                final dateTime = DateTime.parse(hr.time);
                timeStr = DateFormat.j(langCode).format(dateTime);
              } catch (_) {
                timeStr = hr.time;
              }

              return Container(
                width: context.scale(70),
                margin: EdgeInsets.symmetric(horizontal: context.scale(8)),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white10),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: context.scale(12)),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Text(
                        timeStr,
                        style: TextStyle(
                          fontSize: context.scale(12),
                          color: Colors.white70,
                        ),
                      ),
                      WeatherIconMapper(
                        iconUrl: hr.conditionIcon,
                        conditionText: '',
                        size: context.scale(32),
                      ),
                      Text(
                        '${hr.tempC.round()}°',
                        style: TextStyle(
                          fontSize: context.scale(16),
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
