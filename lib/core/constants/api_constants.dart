import 'package:flutter_dotenv/flutter_dotenv.dart';

/// Constants related to the Weather API integration.
class ApiConstants {
  static const String baseUrl = 'https://api.weatherapi.com/v1/';
  static const String currentWeatherEndpoint = 'current.json';
  static const String forecastWeatherEndpoint = 'forecast.json';
  
  /// Fetches API key securely from .env file
  static String get apiKey => dotenv.env['WEATHER_API_KEY'] ?? '';
}
