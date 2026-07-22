import '../entities/weather_entity.dart';
import '../entities/forecast_entity.dart';

/// Contract interface describing weather actions.
abstract class WeatherRepository {
  /// Fetches current weather for a city name.
  Future<WeatherEntity> getCurrentWeather(String city, {String lang = 'en'});

  /// Fetches weather forecast (e.g. 7 days) for a city name.
  Future<ForecastEntity> getWeatherForecast(String city, {String lang = 'en'});
}
