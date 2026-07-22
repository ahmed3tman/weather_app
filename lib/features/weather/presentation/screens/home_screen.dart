import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/l10n/app_localizations.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../core/utils/responsive.dart';
import '../../../../shared/widgets/gradient_background.dart';
import '../../../../shared/widgets/segmented_tab_selector.dart';
import '../cubit/weather_cubit.dart';
import '../cubit/weather_state.dart';
import '../widgets/home_action_overlay.dart';
import '../widgets/current_weather_card.dart';
import '../widgets/hourly_forecast_list.dart';
import '../widgets/error_view.dart';
import 'forecast_screen.dart';

/// Weather Application HomeScreen.
class HomeScreen extends StatefulWidget {
  final ValueChanged<Locale> onLocaleChange;
  final Locale currentLocale;
  final ValueChanged<ThemeMode> onThemeModeChange;
  final ThemeMode currentThemeMode;

  const HomeScreen({
    super.key,
    required this.onLocaleChange,
    required this.currentLocale,
    required this.onThemeModeChange,
    required this.currentThemeMode,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedTab = 0;
  bool _isSearchOpen = false;

  @override
  void initState() {
    super.initState();
    // Fetch default city weather on startup in active locale
    context.read<WeatherCubit>().fetchWeather(
          AppConstants.defaultCity,
          lang: widget.currentLocale.languageCode,
        );
  }

  void _onTabSelected(int index) {
    setState(() {
      _selectedTab = index;
    });
  }

  void _toggleSearch() {
    setState(() {
      _isSearchOpen = !_isSearchOpen;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      extendBodyBehindAppBar: true,
      extendBody: true,
      body: GestureDetector(
        onTap: () {
          if (_isSearchOpen) {
            setState(() {
              _isSearchOpen = false;
            });
          }
        },
        behavior: HitTestBehavior.translucent,
        child: GradientBackground(
          child: Stack(
            children: [
              // Main Weather Content
              Positioned.fill(
                child: BlocConsumer<WeatherCubit, WeatherState>(
                  listener: (context, state) {
                    if (state is WeatherOffline) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(l10n.offlineWarning),
                          backgroundColor: Colors.orange,
                        ),
                      );
                    }
                  },
                  builder: (context, state) {
                    if (state is WeatherError) {
                      return ErrorView(
                        errorMessage: state.message,
                        onRetry: () {
                          context.read<WeatherCubit>().fetchWeather(
                                AppConstants.defaultCity,
                                lang: widget.currentLocale.languageCode,
                              );
                        },
                      );
                    }

                    final isLoading = state is WeatherLoading;
                    dynamic weather;
                    dynamic forecast;

                    if (state is WeatherLoaded) {
                      weather = state.weather;
                      forecast = state.forecast;
                    } else if (state is WeatherOffline) {
                      weather = state.weather;
                      forecast = state.forecast;
                    }

                    return Column(
                      children: [
                        Expanded(
                          child: _buildContent(
                            weather: weather,
                            forecast: forecast,
                            isLoading: isLoading,
                          ),
                        ),
                        // Fixed Bottom Tab Switcher (Never moves during loading!)
                        Padding(
                          padding: EdgeInsets.only(bottom: context.scale(16)),
                          child: SegmentedTabSelector(
                            selectedIndex: _selectedTab,
                            onTabSelected: _onTabSelected,
                            tabs: [
                              l10n.today,
                              l10n.sevenDays,
                            ],
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),

              // Primary Screen Action Overlay (_selectedTab == 0)
              if (_selectedTab == 0)
                HomeActionOverlay(
                  isSearchOpen: _isSearchOpen,
                  onToggleSearch: _toggleSearch,
                  currentThemeMode: widget.currentThemeMode,
                  onThemeModeChange: widget.onThemeModeChange,
                  currentLocale: widget.currentLocale,
                  onLocaleChange: widget.onLocaleChange,
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent({
    required dynamic weather,
    required dynamic forecast,
    required bool isLoading,
  }) {
    if (_selectedTab == 1 && forecast != null && !isLoading) {
      return ForecastScreen(forecast: forecast);
    }

    return SingleChildScrollView(
      child: Column(
        children: [
          CurrentWeatherCard(
            weather: weather,
            isLoading: isLoading || weather == null,
          ),
          SizedBox(height: context.scale(24)),
          HourlyForecastList(
            hours: forecast?.hourlyForecasts,
            isLoading: isLoading || forecast == null,
          ),
          SizedBox(height: context.scale(16)),
        ],
      ),
    );
  }
}
