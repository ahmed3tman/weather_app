import 'package:equatable/equatable.dart';

/// Clean domain entity representing current weather conditions.
class WeatherEntity extends Equatable {
  final String cityName;
  final double tempC;
  final String conditionText;
  final String conditionIcon;
  final double windKmh;
  final int humidity;
  final int chanceOfRain;
  final String localTime;

  const WeatherEntity({
    required this.cityName,
    required this.tempC,
    required this.conditionText,
    required this.conditionIcon,
    required this.windKmh,
    required this.humidity,
    required this.chanceOfRain,
    required this.localTime,
  });

  @override
  List<Object?> get props => [
        cityName,
        tempC,
        conditionText,
        conditionIcon,
        windKmh,
        humidity,
        chanceOfRain,
        localTime,
      ];
}
