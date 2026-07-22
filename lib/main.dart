import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/services/cache_service.dart';
import 'core/utils/network_checker.dart';
import 'features/weather/data/datasources/weather_local_data_source.dart';
import 'features/weather/data/datasources/weather_remote_data_source.dart';
import 'features/weather/data/repositories/weather_repository_impl.dart';
import 'features/weather/domain/usecases/get_current_weather_usecase.dart';
import 'features/weather/domain/usecases/get_forecast_usecase.dart';
import 'my_app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load environment variables securely from .env file
  await dotenv.load(fileName: ".env");

  final prefs = await SharedPreferences.getInstance();
  final cacheService = CacheService(prefs);
  final networkChecker = NetworkChecker();

  final remoteDataSource = WeatherRemoteDataSource();
  final localDataSource = WeatherLocalDataSource(cacheService);

  final repository = WeatherRepositoryImpl(
    remoteDataSource: remoteDataSource,
    localDataSource: localDataSource,
    networkChecker: networkChecker,
  );

  final getCurrentWeatherUsecase = GetCurrentWeatherUsecase(repository);
  final getForecastUsecase = GetForecastUsecase(repository);

  final savedLang = cacheService.getLanguageCode();
  final savedThemeStr = cacheService.getThemeMode();
  final savedTheme = savedThemeStr == 'light' ? ThemeMode.light : ThemeMode.dark;

  runApp(
    MyApp(
      getCurrentWeatherUsecase: getCurrentWeatherUsecase,
      getForecastUsecase: getForecastUsecase,
      cacheService: cacheService,
      initialLocale: Locale(savedLang),
      initialThemeMode: savedTheme,
    ),
  );
}
