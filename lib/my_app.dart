import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:weather_app/l10n/app_localizations.dart';

import 'core/services/cache_service.dart';
import 'core/themes/app_theme.dart';
import 'features/weather/domain/usecases/get_current_weather_usecase.dart';
import 'features/weather/domain/usecases/get_forecast_usecase.dart';
import 'features/weather/presentation/cubit/weather_cubit.dart';
import 'features/weather/presentation/screens/home_screen.dart';

/// Root application widget configuring themes, localizations, and state providers.
class MyApp extends StatefulWidget {
  final GetCurrentWeatherUsecase getCurrentWeatherUsecase;
  final GetForecastUsecase getForecastUsecase;
  final CacheService cacheService;
  final Locale initialLocale;
  final ThemeMode initialThemeMode;

  const MyApp({
    super.key,
    required this.getCurrentWeatherUsecase,
    required this.getForecastUsecase,
    required this.cacheService,
    required this.initialLocale,
    required this.initialThemeMode,
  });

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late Locale _locale;
  late ThemeMode _themeMode;

  @override
  void initState() {
    super.initState();
    _locale = widget.initialLocale;
    _themeMode = widget.initialThemeMode;
  }

  void _setLocale(Locale locale) {
    setState(() {
      _locale = locale;
    });
    widget.cacheService.saveLanguageCode(locale.languageCode);
  }

  void _setThemeMode(ThemeMode mode) {
    setState(() {
      _themeMode = mode;
    });
    widget.cacheService.saveThemeMode(mode == ThemeMode.light ? 'light' : 'dark');
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => WeatherCubit(
        getCurrentWeatherUsecase: widget.getCurrentWeatherUsecase,
        getForecastUsecase: widget.getForecastUsecase,
      ),
      child: MaterialApp(
        title: 'Weather App',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.getLightTheme(_locale.languageCode),
        darkTheme: AppTheme.getDarkTheme(_locale.languageCode),
        themeMode: _themeMode,
        locale: _locale,
        supportedLocales: const [Locale('en'), Locale('ar')],
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        home: HomeScreen(
          onLocaleChange: _setLocale,
          currentLocale: _locale,
          onThemeModeChange: _setThemeMode,
          currentThemeMode: _themeMode,
        ),
      ),
    );
  }
}
