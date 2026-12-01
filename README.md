<div align="center">

<h1>🌤️ Modern Flutter Weather App</h1>

<p>A feature-rich Weather Application built with <strong>Flutter</strong>, <strong>Clean Architecture</strong>, <strong>BLoC / Cubit</strong>, and <strong>MVVM Pattern</strong>. Delivers real-time current weather metrics, 7-day forecasts, dynamic light/dark glassmorphic themes, instant Arabic/English localization, and single-request API architecture.</p>

<p>
  <a href="https://flutter.dev"><img src="https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white" alt="Flutter" /></a>
  <a href="https://dart.dev"><img src="https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white" alt="Dart" /></a>
  <a href="https://pub.dev/packages/flutter_bloc"><img src="https://img.shields.io/badge/State_Management-BLoC_%2F_Cubit-blue?style=for-the-badge" alt="State Management" /></a>
  <img src="https://img.shields.io/badge/Architecture-Clean_Architecture_%2B_MVVM-success?style=for-the-badge" alt="Architecture" />
</p>

<h3>📱 Application Screenshots</h3>

<p>
  <img src="assets/screenshots/IMG_8512.PNG" width="22%" alt="Main Weather Screen Light" />
  <img src="assets/screenshots/IMG_8513.PNG" width="22%" alt="Main Weather Screen Dark" />
  <img src="assets/screenshots/IMG_8514.PNG" width="22%" alt="7-Day Forecast View" />
  <img src="assets/screenshots/IMG_8516.PNG" width="22%" alt="Arabic RTL Layout" />
</p>

</div>

---

## 🚀 Key Features

- **⚡ Unified Single-Request API Payload**: Optimizes network bandwidth and battery usage by fetching current weather metrics and 7-day daily forecasts in a single unified API call (`forecast.json?days=7`).
- **🎨 Dynamic Dark & Light Theme System**: Supports seamless light (Vibrant Sky Blue) and dark (Deep Glassmorphic Slate Navy) themes with local persistence via `SharedPreferences`.
- **🌐 Instant Multi-Language Localization (Arabic / English)**: Full LTR and RTL support with instant cache-based language toggling without redundant network re-fetches.
- **✨ Skeleton Loader With Matched Layout**: The loading state mirrors the loaded card layout with invisible text anchors, so the screen does not jump when data arrives.
- **🔍 Floating Glassmorphic Search Bar**: Autocomplete city search overlay with tap-outside screen dismissal and deduplicated city suggestions.
- **🔤 Integrated Cairo Typography**: Global custom typography using 8 font weights of `Cairo` across all UI components for both Arabic and English text.
- **🔐 API Key Kept Out of the Repo**: The WeatherAPI key is read from a local `.env` file through `flutter_dotenv` and `.env` is git-ignored, so no key is committed. Because `.env` is bundled as a Flutter asset, treat this as keeping keys out of source control rather than hiding them from someone who inspects a built binary.
- **📴 Offline Cache Resilience**: Gracefully displays cached weather data and user notifications when internet connectivity is offline.

---

## 🏗️ Architecture & Design Patterns

The application strictly adheres to **Clean Architecture** combined with the **MVVM Pattern** and **BLoC / Cubit State Management**.

```
                           +------------------------+
                           |   Presentation Layer   |
                           |   (UI Widgets & Cubit) |
                           +-----------+------------+
                                       |
                                       v
                           +------------------------+
                           |      Domain Layer      |
                           |  (Entities & UseCases) |
                           +-----------+------------+
                                       |
                                       v
                           +------------------------+
                           |       Data Layer       |
                           | (DataSources & Models) |
                           +------------------------+
```

### 1. Presentation Layer (MVVM + Cubit)

- **Widgets & Screens**: Decoupled presentation components (`HomeScreen`, `ForecastScreen`, `CurrentWeatherCard`, `HourlyForecastList`, `HomeActionOverlay`).
- **WeatherCubit & WeatherState**: Predictable state management emitting `WeatherLoading`, `WeatherLoaded`, `WeatherOffline`, and `WeatherError`.

### 2. Domain Layer

- **Entities**: Core business objects (`WeatherEntity`, `ForecastEntity`, `DailyForecastItem`, `HourlyForecastItem`).
- **Use Cases**: Encapsulated business rules (`GetCurrentWeatherUsecase`, `GetForecastUsecase`).
- **Repository Contracts**: Abstract interface defining data access bounds (`WeatherRepository`).

### 3. Data Layer

- **Models**: Data transfer objects (`WeatherModel`, `ForecastModel`) with JSON serialization logic.
- **Data Sources**: Remote data fetching via Dio HTTP client (`WeatherRemoteDataSource`).
- **Repository Implementation**: `WeatherRepositoryImpl` orchestrating network calls and domain mapping.

---

## 📂 Project Directory Structure

```
lib/
├── core/
│   ├── constants/       # App constants, API endpoints, city suggestions
│   ├── network/         # Dio HTTP client setup & network checker
│   ├── services/        # SharedPreferences caching service
│   ├── themes/          # AppTheme configuration & Cairo AppFonts definitions
│   └── utils/           # Responsive context scaling extensions
├── features/
│   └── weather/
│       ├── data/
│       │   ├── datasources/ # WeatherRemoteDataSource
│       │   ├── models/      # WeatherModel & ForecastModel JSON parsers
│       │   └── repositories/# WeatherRepositoryImpl
│       ├── domain/
│       │   ├── entities/    # Core domain models
│       │   ├── repositories/# WeatherRepository interface
│       │   └── usecases/    # Weather domain usecases
│       └── presentation/
│           ├── cubit/       # WeatherCubit & WeatherState
│           ├── screens/     # HomeScreen & ForecastScreen
│           └── widgets/     # CurrentWeatherCard, HomeActionOverlay, etc.
├── l10n/                # AR & EN Localization translations (AppLocalizations)
├── shared/
│   └── widgets/         # GradientBackground, SegmentedTabSelector, ShimmerLoading
├── my_app.dart          # Root StatefulWidget configuring Localization & Theme state
└── main.dart            # Main entry point initializing DotEnv & Dependencies
```

---

## 🛠️ Tech Stack & Dependencies

| Category             | Package / Tool                                                    | Purpose                                   |
| :------------------- | :---------------------------------------------------------------- | :---------------------------------------- |
| **Framework**        | [Flutter](https://flutter.dev)                                    | Cross-platform UI Toolkit                 |
| **Language**         | [Dart](https://dart.dev)                                          | Object-oriented client-optimized language |
| **State Management** | [flutter_bloc](https://pub.dev/packages/flutter_bloc)             | Cubit State Management                    |
| **Networking**       | [dio](https://pub.dev/packages/dio)                               | HTTP Client with Interceptors             |
| **Storage**          | [shared_preferences](https://pub.dev/packages/shared_preferences) | Local Key-Value Persistence               |
| **Security**         | [flutter_dotenv](https://pub.dev/packages/flutter_dotenv)         | `.env` Environment Variables Loading      |
| **Localization**     | [flutter_localizations](https://flutter.dev)                      | Official Flutter i18n & RTL/LTR Support   |
| **Formatting**       | [intl](https://pub.dev/packages/intl)                             | Date & Number Localization Formatting     |
| **Fonts**            | Cairo Font Family                                                 | 8 Font Weights for Uniform Typography     |

---

## ⚡ Getting Started & Setup Guide

### Prerequisites

- [Flutter SDK](https://docs.flutter.dev/get-started/install) (v3.0.0 or higher)
- [Dart SDK](https://dart.dev/get-dart)
- Android Studio / Xcode / VS Code
- WeatherAPI Key from [weatherapi.com](https://www.weatherapi.com)

### Installation Steps

1. **Clone the Repository**

   ```bash
   git clone https://github.com/ahmed3tman/weather_app.git
   cd weather_app
   ```

2. **Install Dependencies**

   ```bash
   flutter pub get
   ```

3. **Configure Environment Variables**
   Create a `.env` file in the root project directory:

   ```env
   WEATHER_API_KEY=your_weather_api_key_here
   ```

4. **Run the Application**

   ```bash
   flutter run
   ```

5. **Run the Tests**
   ```bash
   flutter test
   ```

   `test/weather_model_test.dart` and `test/forecast_model_test.dart` cover JSON parsing, defaults and serialization round-trips. They are pure Dart, so they need no network or API key.

---

## 📄 License

No open-source license is granted for this repository. The source is published for portfolio review; copyright stays with the author. Ask before reusing it.

---

## 👨‍💻 Author

**Ahmed Etman**

- GitHub: [@ahmed3tman](https://github.com/ahmed3tman)
- Project Repo: [weather_app](https://github.com/ahmed3tman/weather_app.git)

---

<div align="center">
  <sub>Built with ❤️ using Flutter & Clean Architecture</sub>
</div>
