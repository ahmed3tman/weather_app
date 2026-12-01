import 'package:dio/dio.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/services/dio_client.dart';
import '../models/weather_model.dart';
import '../models/forecast_model.dart';

/// Exception thrown when API responds with an error.
class ServerException implements Exception {
  final String message;
  ServerException(this.message);
}

/// Remote data source responsible for talking to weatherapi.com.
class WeatherRemoteDataSource {
  final DioClient _dioClient;

  WeatherRemoteDataSource({DioClient? dioClient})
      : _dioClient = dioClient ?? DioClient();

  /// Gets current weather conditions from remote endpoint.
  Future<WeatherModel> fetchCurrentWeather(String city, {String lang = 'en'}) async {
    try {
      final response = await _dioClient.dio.get(
        ApiConstants.currentWeatherEndpoint,
        queryParameters: {
          'key': ApiConstants.apiKey,
          'q': city,
          'lang': lang,
          'aqi': 'no',
        },
      );

      if (response.statusCode == 200) {
        return WeatherModel.fromJson(response.data);
      } else {
        throw ServerException('Failed to load weather: ${response.statusCode}');
      }
    } on DioException catch (e) {
      final data = e.response?.data;
      if (data is Map && data['error'] != null) {
        final error = data['error'];
        final code = error['code'];
        final msg = error['message'];
        if (code == 2006 || code == 1002) {
          throw ServerException('API Key is invalid or missing');
        }
        if (e.response?.statusCode == 400) {
          throw ServerException('City not found');
        }
        throw ServerException(msg ?? 'Server error occurred');
      }
      throw ServerException(e.message ?? 'Unknown server error occurred');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  /// Fetches both current weather and forecast in a single API call with days=7.
  Future<({WeatherModel weather, ForecastModel forecast})> fetchUnifiedWeatherData(
    String city, {
    String lang = 'en',
  }) async {
    try {
      final response = await _dioClient.dio.get(
        ApiConstants.forecastWeatherEndpoint,
        queryParameters: {
          'key': ApiConstants.apiKey,
          'q': city,
          'days': 7,
          'lang': lang,
          'aqi': 'no',
          'alerts': 'no',
        },
      );

      if (response.statusCode == 200) {
        final weather = WeatherModel.fromJson(response.data);
        final forecast = ForecastModel.fromJson(response.data);
        return (weather: weather, forecast: forecast);
      } else {
        throw ServerException('Failed to load weather: ${response.statusCode}');
      }
    } on DioException catch (e) {
      final data = e.response?.data;
      if (data is Map && data['error'] != null) {
        final error = data['error'];
        final code = error['code'];
        final msg = error['message'];
        if (code == 2006 || code == 1002) {
          throw ServerException('API Key is invalid or missing');
        }
        if (e.response?.statusCode == 400) {
          throw ServerException('City not found');
        }
        throw ServerException(msg ?? 'Server error occurred');
      }
      throw ServerException(e.message ?? 'Unknown server error occurred');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }

  /// Gets the 7-day weather forecast from the remote endpoint.
  Future<ForecastModel> fetchWeatherForecast(String city, {String lang = 'en'}) async {
    try {
      final response = await _dioClient.dio.get(
        ApiConstants.forecastWeatherEndpoint,
        queryParameters: {
          'key': ApiConstants.apiKey,
          'q': city,
          'days': 7,
          'lang': lang,
          'aqi': 'no',
          'alerts': 'no',
        },
      );

      if (response.statusCode == 200) {
        return ForecastModel.fromJson(response.data);
      } else {
        throw ServerException('Failed to load forecast: ${response.statusCode}');
      }
    } on DioException catch (e) {
      final data = e.response?.data;
      if (data is Map && data['error'] != null) {
        final error = data['error'];
        final code = error['code'];
        final msg = error['message'];
        if (code == 2006 || code == 1002) {
          throw ServerException('API Key is invalid or missing');
        }
        if (e.response?.statusCode == 400) {
          throw ServerException('City not found');
        }
        throw ServerException(msg ?? 'Server error occurred');
      }
      throw ServerException(e.message ?? 'Unknown server error occurred');
    } catch (e) {
      throw ServerException(e.toString());
    }
  }
}
