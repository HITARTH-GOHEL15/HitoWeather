# 🌤 Weatherly

A modern, beautifully designed Flutter weather application with real-time weather data, city search, hourly forecasts, and a 5-day outlook — wrapped in a deep cosmic dark theme with electric teal and amber accents.

---

## Screenshots

| Splash | Onboarding | Home |
|--------|------------|------|
| Deep cosmic intro with animated logo ring | 3-step onboarding with Lottie animations | Live weather with glass-morphism cards |

---

## Features

- **Real-time weather** — live conditions fetched via OpenWeatherMap API
- **GPS location** — auto-detects your current city on launch
- **City search** — search any city worldwide with smart suggestions
- **Hourly forecast** — next 6 time slots with icons and temperatures
- **5-day forecast** — daily min/max temperatures with weather icons
- **Weather grid** — 9 detailed stats: humidity, wind, visibility, pressure, cloudiness, rain volume, sunrise, sunset, and wind direction
- **Dynamic backgrounds** — gradient and Lottie animation change based on weather condition and day/night
- **Onboarding flow** — shown once on first launch, skippable
- **Pull to refresh** — swipe down to reload weather data

---

## Tech Stack

| Layer | Technology |
|-------|-----------|
| Framework | Flutter 3.x (Dart) |
| Weather API | [OpenWeatherMap](https://openweathermap.org/api) — Current Weather + 5-day Forecast |
| Location | `geolocator` + `geocoding` |
| Storage | `shared_preferences` |
| Animations | `lottie` |
| Networking | `http` |
| Fonts | Space Grotesk · DM Sans |

---

## Project Structure

```
lib/
├── main.dart                    # App entry point, theme config
├── SplashScreen.dart            # Animated splash with logo ring
├── OnBoardingScreen.dart        # 3-page onboarding flow
├── HomeScreen.dart              # Main weather dashboard
├── SearchCity.dart              # City search screen
│
├── model/
│   └── weather_model.dart       # WeatherModel, HourlyWeather, DailyWeather
│
├── Services/
│   └── weather_service.dart     # API calls (current + forecast)
│
├── utils/
│   ├── app_theme.dart           # Design tokens — colors, text styles, glass card
│   ├── weather_utils.dart       # Helpers: gradients, icons, formatters
│   └── permission_utils.dart    # Location permission handler
│
└── widgets/
    └── weather_grid_widget.dart # 3×3 stats grid

assets/
├── animations/                  # Lottie JSON files
│   ├── Screen1.json             # Splash logo animation
│   ├── Screen2.json             # Onboarding — city search
│   ├── Screen3.json             # Onboarding — real-time weather
│   ├── snow.json                # Onboarding — forecasts
│   └── loading.json             # Loading spinner
├── fonts/
│   ├── SpaceGrotesk-*.ttf       # Display font
│   └── DMSans-*.ttf             # Body font
└── images/
    ├── app_icon.png
    └── logo.png
```

---

## Getting Started

### 1. Prerequisites

- Flutter SDK `>=3.4.0`
- Dart SDK `>=3.4.0`
- An [OpenWeatherMap API key](https://home.openweathermap.org/api_keys) (free tier works)

### 2. Clone the repo

```bash
git clone https://github.com/your-username/weatherly.git
cd weatherly
```

### 3. Add your API key

Open `lib/Services/weather_service.dart` and replace the placeholder:

```dart
const String apiKey = 'YOUR_API_KEY_HERE';
```

### 4. Add fonts

Download and place in `assets/fonts/`:

- **Space Grotesk** — https://fonts.google.com/specimen/Space+Grotesk
    - `SpaceGrotesk-Regular.ttf`, `Medium.ttf`, `SemiBold.ttf`, `Bold.ttf`
- **DM Sans** — https://fonts.google.com/specimen/DM+Sans
    - `DMSans-Regular.ttf`, `Medium.ttf`, `SemiBold.ttf`

### 5. Install dependencies

```bash
flutter pub get
```

### 6. Run the app

```bash
flutter run
```

---

## Design System

The entire UI is built around a single `AppTheme` class in `lib/utils/app_theme.dart`.

| Token | Value | Usage |
|-------|-------|-------|
| `bgDeep` | `#080B14` | Scaffold background |
| `bgMid` | `#0A1628` | Section backgrounds |
| `bgCard` | `#0D1B2A` | Card surfaces |
| `teal` | `#00E4BE` | Primary accent, active states |
| `amber` | `#FFB43C` | Secondary accent, wind/pressure icons |
| `textPrimary` | `#E8F4F0` | Headings, temperature |
| `textSecondary` | `#7EA8BC` | Labels, descriptions |
| `textMuted` | `#3D6070` | Hints, timestamps |
| `glassBorder` | `#FFFFFF14` | Glass card border |
| `glassFill` | `#FFFFFF08` | Glass card fill |

Fonts: `SpaceGrotesk` for display/numeric values · `DMSans` for body copy.

---

## Dependencies

```yaml
geolocator: ^14.0.2       # GPS location
geocoding: ^4.0.0         # Reverse geocoding
shared_preferences: ^2.5.3 # Onboarding state persistence
lottie: ^3.3.1            # Animations
http: ^1.6.0              # API requests
intl: ^0.20.2             # Date/time formatting
shimmer: ^3.0.0           # Loading shimmer effect
smooth_page_indicator: ^1.1.0 # Page dots
```

---

## Android Permissions

Add to `android/app/src/main/AndroidManifest.xml`:

```xml
<uses-permission android:name="android.permission.INTERNET"/>
<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>
<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>
```

---

## iOS Permissions

Add to `ios/Runner/Info.plist`:

```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>Weatherly needs your location to show local weather.</string>
<key>NSLocationAlwaysUsageDescription</key>
<string>Weatherly needs your location to show local weather.</string>
```

---

## License

MIT License. See [LICENSE](LICENSE) for details.

---

> Built with Flutter · Powered by OpenWeatherMap