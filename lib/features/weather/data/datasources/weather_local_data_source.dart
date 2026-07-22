import 'dart:convert';
import '../../../../core/services/cache_service.dart';
import '../models/weather_model.dart';
import '../models/forecast_model.dart';

/// Exception thrown when no local data is cached.
class CacheException implements Exception {}

/// Local data source responsible for caching/retrieving weather offline data.
class WeatherLocalDataSource {
  final CacheService _cacheService;

  WeatherLocalDataSource(this._cacheService);

  /// Caches raw JSON responses.
  Future<void> cacheWeatherData(WeatherModel weather, ForecastModel forecast) async {
    final Map<String, dynamic> rawMap = {
      'weather': weather.toJson(),
      'forecast': forecast.toJson(),
    };
    final String rawJson = jsonEncode(rawMap);
    await _cacheService.saveWeather(rawJson);
  }

  /// Gets cached current weather model.
  Future<WeatherModel> getCachedWeather() async {
    final jsonString = _cacheService.getCachedWeather();
    if (jsonString == null) {
      throw CacheException();
    }
    final rawMap = jsonDecode(jsonString) as Map<String, dynamic>;
    final weatherMap = rawMap['weather'] ?? {};
    // Inject the first forecast element inside location if it's there to retrieve rain chance.
    final forecastMap = rawMap['forecast'] ?? {};
    weatherMap['forecast'] = forecastMap['forecast'];
    return WeatherModel.fromJson(weatherMap);
  }

  /// Gets cached forecast model.
  Future<ForecastModel> getCachedForecast() async {
    final jsonString = _cacheService.getCachedWeather();
    if (jsonString == null) {
      throw CacheException();
    }
    final rawMap = jsonDecode(jsonString) as Map<String, dynamic>;
    final forecastMap = rawMap['forecast'] ?? {};
    return ForecastModel.fromJson(forecastMap);
  }
}
