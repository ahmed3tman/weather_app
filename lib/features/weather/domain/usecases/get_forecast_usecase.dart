import '../entities/forecast_entity.dart';
import '../repositories/weather_repository.dart';

/// Use case to fetch the weather forecasts.
class GetForecastUsecase {
  final WeatherRepository repository;

  GetForecastUsecase(this.repository);

  Future<ForecastEntity> execute(String city, {String lang = 'en'}) async {
    return await repository.getWeatherForecast(city, lang: lang);
  }
}
