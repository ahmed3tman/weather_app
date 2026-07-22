import 'package:flutter/material.dart';
import 'package:weather_app/l10n/app_localizations.dart';
import '../../../../core/themes/app_fonts.dart';
import '../../../../core/utils/responsive.dart';
import '../../domain/entities/forecast_entity.dart';
import '../widgets/daily_forecast_tile.dart';
import '../widgets/weather_icon_mapper.dart';

/// Weather forecast view containing tomorrow's highlight card and upcoming days list.
class ForecastScreen extends StatelessWidget {
  final ForecastEntity forecast;

  const ForecastScreen({super.key, required this.forecast});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final daily = forecast.dailyForecasts;

    if (daily.isEmpty) {
      return const Center(child: Text('No forecast details found.'));
    }

    // Tomorrow's card highlight if available
    final tomorrow = daily.length > 1 ? daily[1] : daily[0];

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      children: [
        // Highlight tomorrow's weather card
        Container(
          width: double.infinity,
          margin: const EdgeInsets.fromLTRB(10, 0, 10, 0),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: isDark
                  ? [
                      const Color(0xFF1E293B),
                      const Color(0xFF0F172A),
                    ]
                  : [
                      const Color(0xFF2FA2FB),
                      const Color(0xFF0D60D8),
                    ],
            ),
            borderRadius: const BorderRadius.only(
              bottomLeft: Radius.circular(60),
              bottomRight: Radius.circular(60),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.2),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          padding: EdgeInsets.fromLTRB(
            context.scale(20),
            MediaQuery.of(context).padding.top + context.scale(12),
            context.scale(20),
            context.scale(20),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.tomorrow,
                    style: TextStyle(
                      fontSize: context.scale(20),
                      fontWeight: AppFonts.extraBold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: context.scale(8)),
                  Row(
                    children: [
                      Text(
                        '${tomorrow.maxTempC.round()}°',
                        style: TextStyle(
                          fontSize: context.scale(40),
                          fontWeight: AppFonts.black,
                          color: Colors.white,
                        ),
                      ),
                      SizedBox(width: context.scale(8)),
                      Text(
                        '/ ${tomorrow.minTempC.round()}°',
                        style: TextStyle(
                          fontSize: context.scale(20),
                          fontWeight: AppFonts.medium,
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: context.scale(4)),
                  Padding(
                    padding: EdgeInsetsDirectional.only(start: context.scale(6)),
                    child: Text(
                      tomorrow.conditionText,
                      style: TextStyle(
                        fontSize: context.scale(14),
                        fontWeight: AppFonts.medium,
                        color: Colors.white70,
                      ),
                    ),
                  ),
                ],
              ),
              WeatherIconMapper(
                iconUrl: tomorrow.conditionIcon,
                conditionText: tomorrow.conditionText,
                size: context.scale(70),
              ),
            ],
          ),
        ),
        SizedBox(height: context.scale(16)),
        Expanded(
          child: ListView.builder(
            padding: EdgeInsets.zero,
            itemCount: daily.length,
            itemBuilder: (context, index) {
              return DailyForecastTile(day: daily[index]);
            },
          ),
        ),
      ],
    );
  }
}
