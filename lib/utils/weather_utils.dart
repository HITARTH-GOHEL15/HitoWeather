import 'dart:ui';

import 'package:flutter/material.dart';

String formatWeatherText(String apiText) {
  switch (apiText) {
    case "Clear":
      return "Sunny";
    case "Clouds":
      return "Cloudy";
    case "Rain":
      return "Rainy";
    case "Drizzle":
      return "Light Rain";
    case "Thunderstorm":
      return "Storm";
    case "Snow":
      return "Snowy";
    case "Mist":
    case "Haze":
    case "Fog":
      return "Foggy";
    default:
      return apiText;
  }
}
String getWeatherLottie(String apiText, bool isDay) {
  switch (apiText) {
    case "Clear":
      return isDay ? 'assets/animations/sun.json' : 'assets/animations/Moon.json';
    case "Clouds":
      return 'assets/animations/clouds1.json';
    case "Rain":
      return 'assets/animations/rain.json';
    case "Drizzle":
      return 'assets/animations/rain.json';
    case "Thunderstorm":
      return 'assets/animations/thunderstorms.json';
    case "Snow":
      return 'assets/animations/snow.json';
    case "Mist":
    case "Haze":
    case "Fog":
      return 'assets/animations/clouds.json';
    default:
      return 'assets/animations/clouds.json';
  }
}


String formatDescription(String text) {
  return text
      .split(' ')
      .map((word) =>
  word.isNotEmpty
      ? word[0].toUpperCase() + word.substring(1)
      : '')
      .join(' ');
}String formatTimeAMPM(DateTime time) {
  final hour = time.hour % 12 == 0 ? 12 : time.hour % 12;
  final minute = time.minute.toString().padLeft(2, '0');
  final period = time.hour >= 12 ? 'PM' : 'AM';
  return "$hour:$minute $period";
}
List<Color> getWeatherGradient({
  required String condition,
  required bool isDay,
}) {
  switch (condition.toLowerCase()) {

    case "clear":
      return isDay
      // Cold castle morning sky
          ? const [
        Color(0xFF6B7C85), // aged sky blue
        Color(0xFF2E3440), // stone wall
      ]
      // Moonlit castle night
          : const [
        Color(0xFF1B263B), // midnight blue
        Color(0xFF0B0E11), // deep black
      ];

    case "clouds":
      return isDay
      // Heavy stone clouds
          ? const [
        Color(0xFF7A7A73), // weathered stone
        Color(0xFF3A3F45), // iron grey
      ]
      // Dark overcast night
          : const [
        Color(0xFF2B2E34),
        Color(0xFF0E0E0E),
      ];

    case "rain":
    case "drizzle":
      return isDay
      // Rain over old city rooftops
          ? const [
        Color(0xFF5C6B73), // cold slate blue
        Color(0xFF2F3E46), // wet stone
      ]
      // Night rain with torches off
          : const [
        Color(0xFF1C2541),
        Color(0xFF0B0E11),
      ];

    case "thunderstorm":
    // Storm above castle towers
      return const [
        Color(0xFF2A2E35),
        Color(0xFF090A0C),
      ];

    case "snow":
    // Winter castle courtyard
      return const [
        Color(0xFFD8DDE2), // cold parchment white
        Color(0xFF8A9099), // frozen stone
      ];

    case "mist":
    case "fog":
    case "haze":
    // Foggy medieval morning
      return const [
        Color(0xFF9AA5A1), // mist grey
        Color(0xFF4A525A), // damp stone
      ];

    default:
      return const [
        Color(0xFF6B7C85),
        Color(0xFF2E3440),
      ];
  }
}



Icon getWeatherIcon(String iconCode) {
  if (iconCode.contains('01')) {
    return const Icon(Icons.wb_sunny, color: Colors.yellow, size: 28);
  } else if (iconCode.contains('02')) {
    return const Icon(Icons.wb_cloudy, color: Colors.white, size: 28);
  } else if (iconCode.contains('03') || iconCode.contains('04')) {
    return const Icon(Icons.cloud, color: Colors.white, size: 28);
  } else if (iconCode.contains('09') || iconCode.contains('10')) {
    return const Icon(Icons.grain, color: Colors.white, size: 28);
  } else if (iconCode.contains('11')) {
    return const Icon(Icons.flash_on, color: Colors.white, size: 28);
  } else if (iconCode.contains('13')) {
    return const Icon(Icons.ac_unit, color: Colors.white, size: 28);
  } else {
    return const Icon(Icons.cloud, color: Colors.white, size: 28);
  }
}