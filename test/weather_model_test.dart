import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/features/weather/data/models/weather_model.dart';

void main() {
  group('WeatherModel.fromJson', () {
    test('maps a unified forecast.json payload to the domain fields', () {
      final model = WeatherModel.fromJson({
        'location': {
          'name': 'Cairo',
          'localtime': '2026-12-01 10:15',
        },
        'current': {
          'temp_c': 21.5,
          'wind_kph': 12.0,
          'humidity': 54,
          'condition': {
            'text': 'Partly cloudy',
            'icon': '//cdn.weatherapi.com/weather/64x64/day/116.png',
          },
        },
        'forecast': {
          'forecastday': [
            {
              'day': {'daily_chance_of_rain': 40},
            },
          ],
        },
      });

      expect(model.cityName, 'Cairo');
      expect(model.localTime, '2026-12-01 10:15');
      expect(model.tempC, 21.5);
      expect(model.windKmh, 12.0);
      expect(model.humidity, 54);
      expect(model.conditionText, 'Partly cloudy');
      expect(model.conditionIcon, '//cdn.weatherapi.com/weather/64x64/day/116.png');
      expect(model.chanceOfRain, 40);
    });

    test('falls back to safe defaults when sections are missing', () {
      final model = WeatherModel.fromJson({});

      expect(model.cityName, '');
      expect(model.tempC, 0.0);
      expect(model.windKmh, 0.0);
      expect(model.humidity, 0);
      expect(model.chanceOfRain, 0);
      expect(model.localTime, '');
    });

    test('accepts integer temperatures from the API', () {
      final model = WeatherModel.fromJson({
        'location': {'name': 'Alexandria'},
        'current': {'temp_c': 19, 'humidity': 60},
      });

      expect(model.tempC, 19.0);
      expect(model.humidity, 60);
    });
  });

  group('WeatherModel.toJson', () {
    test('round-trips through fromJson without losing values', () {
      const original = WeatherModel(
        cityName: 'Giza',
        tempC: 24.25,
        conditionText: 'Sunny',
        conditionIcon: 'sun.png',
        windKmh: 8.5,
        humidity: 31,
        chanceOfRain: 5,
        localTime: '2026-12-01 12:00',
      );

      final restored = WeatherModel.fromJson(original.toJson());

      expect(restored, equals(original));
    });
  });
}
