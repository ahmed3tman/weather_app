import 'package:flutter/material.dart';
import 'package:weather_app/l10n/app_localizations.dart';
import '../../../../core/themes/app_fonts.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../shared/widgets/shimmer_loading.dart';
import '../../domain/entities/weather_entity.dart';
import 'weather_icon_mapper.dart';

/// Card widget to display current weather primary parameters.
class CurrentWeatherCard extends StatelessWidget {
  final WeatherEntity? weather;
  final bool isLoading;

  const CurrentWeatherCard({
    super.key,
    this.weather,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    final topPadding = MediaQuery.of(context).padding.top + context.scale(12);

    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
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
        context.scale(24),
        topPadding,
        context.scale(24),
        context.scale(24),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // City Name Row (Location icon remains visible!)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.location_on, color: Colors.white, size: 22),
              const SizedBox(width: 4),
              if (isLoading || weather == null)
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Opacity(
                      opacity: 0,
                      child: Text(
                        weather?.cityName ?? 'Cairo City Name',
                        style: TextStyle(
                          fontSize: context.scale(26),
                          fontWeight: AppFonts.bold,
                        ),
                      ),
                    ),
                    ShimmerLoading(
                      width: context.scale(130),
                      height: context.scale(22),
                      borderRadius: 11,
                    ),
                  ],
                )
              else
                Text(
                  weather!.cityName,
                  style: TextStyle(
                    fontSize: context.scale(26),
                    fontWeight: AppFonts.bold,
                    color: Colors.white,
                  ),
                ),
            ],
          ),
          SizedBox(height: context.scale(2)),
          // Local Time
          if (isLoading || weather == null)
            Stack(
              alignment: Alignment.center,
              children: [
                Opacity(
                  opacity: 0,
                  child: Text(
                    weather?.localTime ?? '2026-07-22 16:40',
                    style: TextStyle(
                      fontSize: context.scale(13),
                      fontWeight: AppFonts.light,
                    ),
                  ),
                ),
                ShimmerLoading(
                  width: context.scale(90),
                  height: context.scale(12),
                  borderRadius: 6,
                ),
              ],
            )
          else
            Text(
              weather!.localTime,
              style: TextStyle(
                fontSize: context.scale(13),
                fontWeight: AppFonts.light,
                color: Colors.white70,
              ),
            ),
          SizedBox(height: context.scale(8)),
          // Condition Icon
          if (isLoading || weather == null)
            ShimmerLoading(
              width: context.scale(150),
              height: context.scale(150),
              borderRadius: 75,
            )
          else
            WeatherIconMapper(
              iconUrl: weather!.conditionIcon,
              conditionText: weather!.conditionText,
              size: context.scale(150),
            ),
          SizedBox(height: context.scale(4)),
          // Temperature Degree
          if (isLoading || weather == null)
            Stack(
              alignment: Alignment.center,
              children: [
                Opacity(
                  opacity: 0,
                  child: Text(
                    '${weather?.tempC.round() ?? 39}°',
                    style: TextStyle(
                      fontSize: context.scale(68),
                      fontWeight: AppFonts.bold,
                    ),
                  ),
                ),
                ShimmerLoading(
                  width: context.scale(100),
                  height: context.scale(56),
                  borderRadius: 14,
                ),
              ],
            )
          else
            Text(
              '${weather!.tempC.round()}°',
              style: TextStyle(
                fontSize: context.scale(68),
                fontWeight: AppFonts.bold,
                color: Colors.white,
              ),
            ),
          // Condition Text
          if (isLoading || weather == null)
            Stack(
              alignment: Alignment.center,
              children: [
                Opacity(
                  opacity: 0,
                  child: Text(
                    weather?.conditionText ?? 'Sunny Weather',
                    style: TextStyle(
                      fontSize: context.scale(18),
                      fontWeight: AppFonts.medium,
                    ),
                  ),
                ),
                ShimmerLoading(
                  width: context.scale(110),
                  height: context.scale(16),
                  borderRadius: 8,
                ),
              ],
            )
          else
            Text(
              weather!.conditionText,
              style: TextStyle(
                fontSize: context.scale(18),
                fontWeight: AppFonts.medium,
                color: Colors.white70,
              ),
            ),
          SizedBox(height: context.scale(20)),
          // Details Row (Icons & Labels stay visible!)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildDetailItem(
                context,
                Icons.air,
                l10n.windSpeed,
                (isLoading || weather == null)
                    ? null
                    : l10n.kmh(weather!.windKmh.toStringAsFixed(1)),
              ),
              _buildDetailItem(
                context,
                Icons.water_drop,
                l10n.humidity,
                (isLoading || weather == null)
                    ? null
                    : '${weather!.humidity}%',
              ),
              _buildDetailItem(
                context,
                Icons.umbrella,
                l10n.chanceOfRain,
                (isLoading || weather == null)
                    ? null
                    : '${weather!.chanceOfRain}%',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailItem(
    BuildContext context,
    IconData icon,
    String label,
    String? value,
  ) {
    return Column(
      children: [
        // Static icon stays visible!
        Icon(icon, color: Colors.white70, size: context.scale(22)),
        SizedBox(height: context.scale(6)),
        // Dynamic value or Shimmer
        if (value == null)
          Stack(
            alignment: Alignment.center,
            children: [
              Opacity(
                opacity: 0,
                child: Text(
                  '14.8 km/h',
                  style: TextStyle(
                    fontSize: context.scale(15),
                    fontWeight: AppFonts.semiBold,
                  ),
                ),
              ),
              ShimmerLoading(
                width: context.scale(45),
                height: context.scale(14),
                borderRadius: 7,
              ),
            ],
          )
        else
          Text(
            value,
            style: TextStyle(
              fontSize: context.scale(15),
              fontWeight: AppFonts.semiBold,
              color: Colors.white,
            ),
          ),
        SizedBox(height: context.scale(2)),
        // Static label stays visible!
        Text(
          label,
          style: TextStyle(
            fontSize: context.scale(11),
            fontWeight: AppFonts.regular,
            color: Colors.white60,
          ),
        ),
      ],
    );
  }
}
