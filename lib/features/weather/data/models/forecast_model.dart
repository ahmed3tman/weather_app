import '../../domain/entities/forecast_entity.dart';

/// Data class extending [ForecastEntity] to add JSON serialization support.
class ForecastModel extends ForecastEntity {
  const ForecastModel({
    required super.hourlyForecasts,
    required super.dailyForecasts,
  });

  /// Factory constructor to build [ForecastModel] from API JSON response.
  factory ForecastModel.fromJson(Map<String, dynamic> json) {
    final forecast = json['forecast'] ?? {};
    final forecastday = forecast['forecastday'] as List? ?? [];

    final List<HourlyForecastItem> hourlyList = [];
    final List<DailyForecastItem> dailyList = [];

    if (forecastday.isNotEmpty) {
      // Parse today's hourly forecasts
      final todayObj = forecastday[0];
      final hourList = todayObj['hour'] as List? ?? [];
      for (var hr in hourList) {
        final cond = hr['condition'] ?? {};
        hourlyList.add(
          HourlyForecastItem(
            time: hr['time'] ?? '',
            tempC: (hr['temp_c'] ?? 0.0).toDouble(),
            conditionIcon: cond['icon'] ?? '',
          ),
        );
      }

      // Parse daily forecasts (for up to 7 days depending on API result)
      for (var day in forecastday) {
        final dayInfo = day['day'] ?? {};
        final cond = dayInfo['condition'] ?? {};
        dailyList.add(
          DailyForecastItem(
            date: day['date'] ?? '',
            maxTempC: (dayInfo['maxtemp_c'] ?? 0.0).toDouble(),
            minTempC: (dayInfo['mintemp_c'] ?? 0.0).toDouble(),
            conditionText: cond['text'] ?? '',
            conditionIcon: cond['icon'] ?? '',
          ),
        );
      }
    }

    return ForecastModel(
      hourlyForecasts: hourlyList,
      dailyForecasts: dailyList,
    );
  }

  /// Exports model to a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'forecast': {
        'forecastday': dailyForecasts.map((day) {
          final isFirst = dailyForecasts.indexOf(day) == 0;
          return {
            'date': day.date,
            'day': {
              'maxtemp_c': day.maxTempC,
              'mintemp_c': day.minTempC,
              'condition': {
                'text': day.conditionText,
                'icon': day.conditionIcon,
              }
            },
            if (isFirst)
              'hour': hourlyForecasts.map((hr) => {
                'time': hr.time,
                'temp_c': hr.tempC,
                'condition': {
                  'icon': hr.conditionIcon,
                }
              }).toList()
          };
        }).toList()
      }
    };
  }
}
