import 'package:equatable/equatable.dart';

/// Hourly item within the forecast entity.
class HourlyForecastItem extends Equatable {
  final String time;
  final double tempC;
  final String conditionIcon;

  const HourlyForecastItem({
    required this.time,
    required this.tempC,
    required this.conditionIcon,
  });

  @override
  List<Object?> get props => [time, tempC, conditionIcon];
}

/// Daily forecast details item.
class DailyForecastItem extends Equatable {
  final String date;
  final double maxTempC;
  final double minTempC;
  final String conditionText;
  final String conditionIcon;

  const DailyForecastItem({
    required this.date,
    required this.maxTempC,
    required this.minTempC,
    required this.conditionText,
    required this.conditionIcon,
  });

  @override
  List<Object?> get props => [date, maxTempC, minTempC, conditionText, conditionIcon];
}

/// Pure domain entity containing weather forecast details.
class ForecastEntity extends Equatable {
  final List<HourlyForecastItem> hourlyForecasts;
  final List<DailyForecastItem> dailyForecasts;

  const ForecastEntity({
    required this.hourlyForecasts,
    required this.dailyForecasts,
  });

  @override
  List<Object?> get props => [hourlyForecasts, dailyForecasts];
}
