import 'package:flutter/material.dart';
import '../../../../core/constants/city_suggestions.dart';
import '../../../../core/utils/responsive.dart';
import 'package:weather_app/l10n/app_localizations.dart';

/// Responsive Search Bar with integrated input debounce functionality.
class SearchBarWidget extends StatefulWidget {
  final ValueChanged<String> onSearch;

  const SearchBarWidget({super.key, required this.onSearch});

  @override
  State<SearchBarWidget> createState() => _SearchBarWidgetState();
}

class _SearchBarWidgetState extends State<SearchBarWidget> {
  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return RawAutocomplete<String>(
      optionsBuilder: (TextEditingValue textEditingValue) {
        final query = textEditingValue.text.trim();
        if (query.isEmpty) {
          return const Iterable<String>.empty();
        }
        final langCode = Localizations.localeOf(context).languageCode;
        final suggestions = CitySuggestions.getSuggestions(langCode);
        final lowerQuery = query.toLowerCase();
        final matches = suggestions.where((String city) {
          return city.toLowerCase().startsWith(lowerQuery);
        }).toSet();
        return matches;
      },
      fieldViewBuilder: (
        BuildContext context,
        TextEditingController textEditingController,
        FocusNode focusNode,
        VoidCallback onFieldSubmitted,
      ) {
        void triggerSearch() {
          final query = textEditingController.text.trim();
          if (query.isNotEmpty) {
            focusNode.unfocus();
            widget.onSearch(query);
          }
        }

        final isDark = Theme.of(context).brightness == Brightness.dark;

        return Container(
          decoration: BoxDecoration(
            color: (isDark ? const Color(0xFF0F172A) : const Color(0xFF1E293B))
                .withValues(alpha: 0.85),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.white30, width: 1.5),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.3),
                blurRadius: 15,
                offset: const Offset(0, 5),
              ),
            ],
          ),
            child: TextField(
              controller: textEditingController,
              focusNode: focusNode,
              onSubmitted: (_) {
                triggerSearch();
                onFieldSubmitted();
              },
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: l10n.searchHint,
                hintStyle: const TextStyle(color: Colors.white54),
                border: InputBorder.none,
                prefixIcon: IconButton(
                  icon: const Icon(Icons.search, color: Colors.white70),
                  onPressed: triggerSearch,
                ),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear, color: Colors.white70),
                  onPressed: () {
                    textEditingController.clear();
                  },
                ),
                contentPadding: EdgeInsets.symmetric(
                  horizontal: context.scale(20),
                  vertical: context.scale(15),
                ),
              ),
            ),
          );
        },
        optionsViewBuilder: (
          BuildContext context,
          AutocompleteOnSelected<String> onSelected,
          Iterable<String> options,
        ) {
          return Align(
            alignment: Alignment.topLeft,
            child: Container(
              width: context.screenWidth - context.scale(48),
              margin: const EdgeInsets.only(top: 4.0),
              child: Material(
                color: const Color(0xFF0E1420),
                elevation: 4.0,
                borderRadius: BorderRadius.circular(16),
                clipBehavior: Clip.antiAlias,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white12),
                  ),
                  constraints: BoxConstraints(maxHeight: context.scale(220)),
                  child: ListView.builder(
                    padding: EdgeInsets.zero,
                    shrinkWrap: true,
                    itemCount: options.length,
                    itemBuilder: (BuildContext context, int index) {
                      final String option = options.elementAt(index);
                      return ListTile(
                        dense: true,
                        title: Text(
                          option,
                          style: const TextStyle(color: Colors.white, fontSize: 15),
                        ),
                        onTap: () {
                          onSelected(option);
                          widget.onSearch(option);
                        },
                      );
                    },
                  ),
                ),
              ),
            ),
          );
        },
      );
  }
}
