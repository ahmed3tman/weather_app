import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/repositories/weather_repository_impl.dart';
import '../../domain/usecases/get_current_weather_usecase.dart';
import '../../domain/usecases/get_forecast_usecase.dart';
import 'weather_state.dart';

/// Cubit responsible for processing weather retrieval and caching logic.
class WeatherCubit extends Cubit<WeatherState> {
  final GetCurrentWeatherUsecase getCurrentWeatherUsecase;
  final GetForecastUsecase getForecastUsecase;
  String _lastCity = 'Cairo';

  WeatherCubit({
    required this.getCurrentWeatherUsecase,
    required this.getForecastUsecase,
  }) : super(WeatherInitial());

  String get lastCity => _lastCity;

  /// Triggers weather fetching for a given city and locale in a single API call.
  Future<void> fetchWeather(String city, {String lang = 'en'}) async {
    _lastCity = city;
    emit(WeatherLoading());
    try {
      final repo = getCurrentWeatherUsecase.repository as WeatherRepositoryImpl;
      final isConnected = await repo.networkChecker.isConnected;

      if (isConnected) {
        // Single API request for both current weather & 3-day forecast
        final data = await repo.remoteDataSource.fetchUnifiedWeatherData(city, lang: lang);
        await repo.localDataSource.cacheWeatherData(
          data.weather as dynamic,
          data.forecast as dynamic,
        );
        emit(WeatherLoaded(weather: data.weather, forecast: data.forecast));
      } else {
        final weather = await repo.localDataSource.getCachedWeather();
        final forecast = await repo.localDataSource.getCachedForecast();
        emit(WeatherOffline(weather: weather, forecast: forecast));
      }
    } catch (e) {
      if (e is OfflineNoCacheException) {
        emit(const WeatherError('No internet connection and no cached data available.'));
      } else {
        emit(WeatherError(e.toString().replaceAll('Exception: ', '')));
      }
    }
  }
}
