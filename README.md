
# 🌦️ Weatherly — Flutter Weather App

**License:** Flutter · OpenWeather API

Weatherly is a modern Flutter-based weather application that provides **real-time weather information** and a **5-day future weather forecast** for any city or the user’s current location.

The app uses the **OpenWeather API** and requires **location permission** to deliver accurate, location-based weather updates with a clean and intuitive user interface.

---

## 🌟 Overview

Weatherly is designed as:
- A **daily-use weather app** for real users
- A **portfolio-grade Flutter project** demonstrating real-world API usage and location handling

The app focuses on:
- Accurate weather data
- City-based search
- GPS-based weather using location permission
- Clean and responsive UI

---

## 🧠 What Weatherly Does

- 🌍 Shows **current weather conditions**
- 📅 Displays a **5-day future weather forecast**
- 🔍 Allows users to **search weather by city name**
- 📍 Uses **device location (with user permission)** to fetch local weather
- 🌡️ Displays temperature, feels-like, humidity, wind, pressure, and visibility
- 🔄 Handles loading states, errors, and permission flow properly

---

## ✨ Features

### 🌤️ Current Weather
- Current temperature
- Weather condition (clear, clouds, smoke, rain, etc.)
- Feels-like temperature
- City name and country
- Dynamic UI based on weather condition

### 📆 5-Day Weather Forecast
- Daily forecast for the next 5 days
- Minimum and maximum temperature
- Weather icons and descriptions
- Clean list-based forecast layout

### 🔍 City Search
- Search weather by city name
- Instant weather update on search
- Supports global cities

### 📍 Location Permission
- Requests user permission for location access
- Fetches weather based on current GPS location
- Gracefully handles permission denial

### 📊 Weather Details
- Humidity
- Wind speed and direction
- Visibility
- Pressure
- Cloudiness
- Sunrise and sunset time

---

## 🧰 Tech Stack

### 🔹 Frontend
- Flutter
- Dart
- Material UI

### 🔹 API / Backend
- OpenWeather API
- REST API integration
- JSON response parsing

### 🔹 Architecture
- Modular Flutter project structure
- Separation of UI and data logic
- Clean and maintainable codebase

---

## ☁️ Data & API Architecture

- OpenWeather API is the **single data source**
- API endpoints used:
  - Current weather
  - 5-day / 3-hour forecast (processed as daily)
- API responses parsed into Flutter models
- Error and loading state handling implemented

---

## 📁 Repository Structure

```text
lib/
├── models/
│   ├── weather_model.dart
│   └── forecast_model.dart
│
├── services/
│   ├── weather_api_service.dart
│   └── api_constants.dart
│
├── screens/
│   ├── home_screen.dart
│   ├── search_screen.dart
│   └── forecast_screen.dart
│
├── widgets/
│   ├── weather_card.dart
│   ├── forecast_tile.dart
│   └── weather_info_tile.dart
│
└── main.dart
````

---

## 🧩 Architecture Overview

* **Models Layer**
  Handles weather and forecast data parsing from API responses.

* **Services Layer**
  Manages OpenWeather API calls and networking logic.

* **Screens Layer**
  UI screens for current weather, city search, and 5-day forecast.

* **Widgets Layer**
  Reusable UI components for weather details and forecast items.

* **Main Entry Point**
  Initializes the app and manages navigation.

Designed for **clarity, scalability, and real-world usage**.

---

## ⚙️ Setup & Run

### 1️⃣ Clone Repository

```bash
git clone https://github.com/your-username/weatherly.git
cd weatherly
```

### 2️⃣ OpenWeather API Configuration

* Create an account on **OpenWeather**
* Generate an API key
* Add your API key to the project configuration

Example:

```dart
const String apiKey = "YOUR_API_KEY";
```

⚠️ **Never commit API keys to GitHub**

---

### 3️⃣ Location Permission

* App requests location permission at runtime
* Required to fetch weather based on current location
* Works even without permission using city search

---

### 4️⃣ Run App

```bash
flutter pub get
flutter run
```

---

## 🔐 Security Notes

* API keys must be kept private
* Do not hardcode sensitive credentials
* Handle user permissions responsibly

---

## 🧪 Testing

* Test city search with valid and invalid names
* Test location permission allow/deny flow
* Verify 5-day forecast accuracy
* Test on emulator and real device

---

## 📌 Roadmap

* ⭐ Favorite cities
* 🌙 Dark mode
* 🔔 Weather alerts
* 🌐 Multi-language support
* 📊 Weather charts

---

## 🤝 Contributing

Contributions are welcome!

### Steps to Contribute

1. Fork the repository
2. Create a feature branch
3. Commit clean and readable code
4. Open a Pull Request

---

## 📜 Disclaimer

Weather data is provided by **OpenWeather**.
This project is created for **educational and portfolio purposes** only.

---

## 👨‍💻 Author

**Devendra Jethva**
Flutter Developer | App Developer

---

## ⭐ Support This Project

If you like Weatherly:

* ⭐ Star the repository
* 🍴 Fork it
* 🤝 Contribute
* 📢 Share with others


