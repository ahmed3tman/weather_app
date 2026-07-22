import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/responsive.dart';
import '../cubit/weather_cubit.dart';
import 'search_bar_widget.dart';

/// Floating action buttons (Search, Theme, Language) and search bar overlay for the primary home screen.
class HomeActionOverlay extends StatelessWidget {
  final bool isSearchOpen;
  final VoidCallback onToggleSearch;
  final ThemeMode currentThemeMode;
  final ValueChanged<ThemeMode> onThemeModeChange;
  final Locale currentLocale;
  final ValueChanged<Locale> onLocaleChange;

  const HomeActionOverlay({
    super.key,
    required this.isSearchOpen,
    required this.onToggleSearch,
    required this.currentThemeMode,
    required this.onThemeModeChange,
    required this.currentLocale,
    required this.onLocaleChange,
  });

  @override
  Widget build(BuildContext context) {
    final topPadding = MediaQuery.of(context).padding.top + context.scale(8);

    return Stack(
      children: [
        // Top-Left Action Button: Search Lens (🔍)
        Positioned.directional(
          textDirection: Directionality.of(context),
          top: topPadding + context.scale(4),
          start: context.scale(22),
          child: SizedBox(
            width: context.scale(42),
            height: context.scale(42),
            child: Material(
              color: Colors.white.withValues(alpha: 0.2),
              shape: const CircleBorder(),
              clipBehavior: Clip.antiAlias,
              child: IconButton(
                padding: EdgeInsets.zero,
                icon: Icon(
                  isSearchOpen ? Icons.close : Icons.search,
                  color: Colors.white,
                  size: context.scale(20),
                ),
                onPressed: onToggleSearch,
              ),
            ),
          ),
        ),

        // Top-Right Action Buttons: Stacked Theme (☀️/🌙) & Language ('ع'/'EN')
        Positioned.directional(
          textDirection: Directionality.of(context),
          top: topPadding + context.scale(4),
          end: context.scale(22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Theme Toggle Button
              SizedBox(
                width: context.scale(42),
                height: context.scale(42),
                child: Material(
                  color: Colors.white.withValues(alpha: 0.2),
                  shape: const CircleBorder(),
                  clipBehavior: Clip.antiAlias,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    icon: Icon(
                      currentThemeMode == ThemeMode.dark
                          ? Icons.light_mode
                          : Icons.dark_mode,
                      color: Colors.white,
                      size: context.scale(20),
                    ),
                    onPressed: () {
                      onThemeModeChange(
                        currentThemeMode == ThemeMode.dark
                            ? ThemeMode.light
                            : ThemeMode.dark,
                      );
                    },
                  ),
                ),
              ),
              SizedBox(height: context.scale(8)),
              // Language Toggle Button
              SizedBox(
                width: context.scale(42),
                height: context.scale(42),
                child: Material(
                  color: Colors.white.withValues(alpha: 0.2),
                  shape: const CircleBorder(),
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () {
                      final newLocale = currentLocale.languageCode == 'en'
                          ? const Locale('ar')
                          : const Locale('en');
                      onLocaleChange(newLocale);
                    },
                    child: Center(
                      child: Text(
                        currentLocale.languageCode == 'en' ? 'ع' : 'EN',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: context.scale(13),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        // Floating Search Overlay Bar
        if (isSearchOpen)
          Positioned(
            top: topPadding + context.scale(54),
            left: context.scale(22),
            right: context.scale(22),
            child: Material(
              elevation: 8,
              borderRadius: BorderRadius.circular(30),
              color: Colors.transparent,
              child: SearchBarWidget(
                onSearch: (city) {
                  onToggleSearch();
                  context.read<WeatherCubit>().fetchWeather(
                        city,
                        lang: currentLocale.languageCode,
                      );
                },
              ),
            ),
          ),
      ],
    );
  }
}
