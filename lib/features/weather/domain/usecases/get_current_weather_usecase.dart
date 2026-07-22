import '../entities/weather_entity.dart';
import '../repositories/weather_repository.dart';

/// Use case to fetch the current weather conditions.
class GetCurrentWeatherUsecase {
  final WeatherRepository repository;

  GetCurrentWeatherUsecase(this.repository);

  Future<WeatherEntity> execute(String city, {String lang = 'en'}) async {
    return await repository.getCurrentWeather(city, lang: lang);
  }
}
