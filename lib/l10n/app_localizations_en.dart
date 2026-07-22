// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Weather App';

  @override
  String get searchHint => 'Search for a city...';

  @override
  String get humidity => 'Humidity';

  @override
  String get windSpeed => 'Wind Speed';

  @override
  String get chanceOfRain => 'Rain Chance';

  @override
  String get today => 'Today';

  @override
  String get sevenDays => '7 Days';

  @override
  String get offlineWarning => 'Offline: Displaying cached data.';

  @override
  String get tomorrow => 'Tomorrow';

  @override
  String get errorMessage => 'An error occurred, please try again.';

  @override
  String get cityNotFound => 'City not found. Please try another name.';

  @override
  String get noInternet => 'No internet connection.';

  @override
  String kmh(String speed) {
    return '$speed km/h';
  }

  @override
  String get hourlyForecast => 'Hourly Forecast';
}
