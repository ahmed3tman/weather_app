import '../../domain/entities/weather_entity.dart';

/// Data class extending [WeatherEntity] to add JSON serialization support.
class WeatherModel extends WeatherEntity {
  const WeatherModel({
    required super.cityName,
    required super.tempC,
    required super.conditionText,
    required super.conditionIcon,
    required super.windKmh,
    required super.humidity,
    required super.chanceOfRain,
    required super.localTime,
  });

  /// Factory constructors to build [WeatherModel] from API JSON.
  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    // Current weather API might have slightly different JSON structures
    final location = json['location'] ?? {};
    final current = json['current'] ?? {};
    final condition = current['condition'] ?? {};

    // In a direct current.json payload, there's no direct forecast chance of rain.
    // However, if parsing a full forecast payload, we can extract rain chance.
    int rainChance = 0;
    final forecast = json['forecast'] ?? {};
    final forecastday = forecast['forecastday'] as List?;
    if (forecastday != null && forecastday.isNotEmpty) {
      final dayObj = forecastday[0]['day'] ?? {};
      rainChance = (dayObj['daily_chance_of_rain'] ?? 0).toInt();
    }

    return WeatherModel(
      cityName: location['name'] ?? '',
      tempC: (current['temp_c'] ?? 0.0).toDouble(),
      conditionText: condition['text'] ?? '',
      conditionIcon: condition['icon'] ?? '',
      windKmh: (current['wind_kph'] ?? 0.0).toDouble(),
      humidity: (current['humidity'] ?? 0).toInt(),
      chanceOfRain: rainChance,
      localTime: location['localtime'] ?? '',
    );
  }

  /// Exports model to a JSON map.
  Map<String, dynamic> toJson() {
    return {
      'location': {
        'name': cityName,
        'localtime': localTime,
      },
      'current': {
        'temp_c': tempC,
        'wind_kph': windKmh,
        'humidity': humidity,
        'condition': {
          'text': conditionText,
          'icon': conditionIcon,
        }
      },
      'forecast': {
        'forecastday': [
          {
            'day': {
              'daily_chance_of_rain': chanceOfRain,
            }
          }
        ]
      }
    };
  }
}
