import 'package:flutter_test/flutter_test.dart';
import 'package:weather_app/features/weather/data/models/forecast_model.dart';

void main() {
  final payload = {
    'forecast': {
      'forecastday': [
        {
          'date': '2026-12-01',
          'day': {
            'maxtemp_c': 25.0,
            'mintemp_c': 15.5,
            'condition': {'text': 'Sunny', 'icon': 'sun.png'},
          },
          'hour': [
            {
              'time': '2026-12-01 00:00',
              'temp_c': 16.0,
              'condition': {'icon': 'moon.png'},
            },
            {
              'time': '2026-12-01 01:00',
              'temp_c': 15.5,
              'condition': {'icon': 'moon.png'},
            },
          ],
        },
        {
          'date': '2026-12-02',
          'day': {
            'maxtemp_c': 23.0,
            'mintemp_c': 14.0,
            'condition': {'text': 'Light rain', 'icon': 'rain.png'},
          },
        },
      ],
    },
  };

  group('ForecastModel.fromJson', () {
    test('parses every forecast day', () {
      final model = ForecastModel.fromJson(payload);

      expect(model.dailyForecasts.length, 2);
      expect(model.dailyForecasts.first.date, '2026-12-01');
      expect(model.dailyForecasts.first.maxTempC, 25.0);
      expect(model.dailyForecasts.first.minTempC, 15.5);
      expect(model.dailyForecasts.first.conditionText, 'Sunny');
      expect(model.dailyForecasts.last.date, '2026-12-02');
      expect(model.dailyForecasts.last.conditionText, 'Light rain');
    });

    test('parses hourly entries from the first day only', () {
      final model = ForecastModel.fromJson(payload);

      expect(model.hourlyForecasts.length, 2);
      expect(model.hourlyForecasts.first.time, '2026-12-01 00:00');
      expect(model.hourlyForecasts.first.tempC, 16.0);
      expect(model.hourlyForecasts.last.tempC, 15.5);
    });

    test('returns empty lists when there is no forecast section', () {
      final model = ForecastModel.fromJson({});

      expect(model.dailyForecasts, isEmpty);
      expect(model.hourlyForecasts, isEmpty);
    });

    test('tolerates a day without an hour list', () {
      final model = ForecastModel.fromJson({
        'forecast': {
          'forecastday': [
            {
              'date': '2026-12-03',
              'day': {'maxtemp_c': 20},
            },
          ],
        },
      });

      expect(model.hourlyForecasts, isEmpty);
      expect(model.dailyForecasts.single.maxTempC, 20.0);
    });
  });

  group('ForecastModel.toJson', () {
    test('round-trips daily and hourly values', () {
      final original = ForecastModel.fromJson(payload);
      final restored = ForecastModel.fromJson(original.toJson());

      expect(restored.dailyForecasts, equals(original.dailyForecasts));
      expect(restored.hourlyForecasts, equals(original.hourlyForecasts));
    });
  });
}
