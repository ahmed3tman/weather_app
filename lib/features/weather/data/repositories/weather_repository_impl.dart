import '../../../../core/utils/network_checker.dart';
import '../../domain/entities/forecast_entity.dart';
import '../../domain/entities/weather_entity.dart';
import '../../domain/repositories/weather_repository.dart';
import '../datasources/weather_local_data_source.dart';
import '../datasources/weather_remote_data_source.dart';

/// Exception specifically thrown when offline without cache data.
class OfflineNoCacheException implements Exception {}

/// Concrete implementation of the WeatherRepository interface.
class WeatherRepositoryImpl implements WeatherRepository {
  final WeatherRemoteDataSource remoteDataSource;
  final WeatherLocalDataSource localDataSource;
  final NetworkChecker networkChecker;

  WeatherRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
    required this.networkChecker,
  });

  @override
  Future<WeatherEntity> getCurrentWeather(String city, {String lang = 'en'}) async {
    if (await networkChecker.isConnected) {
      try {
        final weather = await remoteDataSource.fetchCurrentWeather(city, lang: lang);
        return weather;
      } catch (e) {
        try {
          return await localDataSource.getCachedWeather();
        } catch (_) {
          throw e;
        }
      }
    } else {
      try {
        return await localDataSource.getCachedWeather();
      } catch (_) {
        throw OfflineNoCacheException();
      }
    }
  }

  @override
  Future<ForecastEntity> getWeatherForecast(String city, {String lang = 'en'}) async {
    if (await networkChecker.isConnected) {
      try {
        final forecast = await remoteDataSource.fetchWeatherForecast(city, lang: lang);
        return forecast;
      } catch (e) {
        try {
          return await localDataSource.getCachedForecast();
        } catch (_) {
          throw e;
        }
      }
    } else {
      try {
        return await localDataSource.getCachedForecast();
      } catch (_) {
        throw OfflineNoCacheException();
      }
    }
  }
}
