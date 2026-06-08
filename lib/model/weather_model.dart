import '../utils/weather_utils.dart';

class WeatherModel {
  final String cityName;
  final String main;
  final String description;

  final double temp;
  final double feelsLike;
  final double minTemp;
  final double maxTemp;

  final int humidity;
  final int pressure;
  final int cloudiness;

  final double windSpeed;
  final int windDeg;
  final double visibility;
  final double rainVolume;

  final DateTime sunrise;
  final DateTime sunset;
  final DateTime localTime;
  final bool isDay;

  WeatherModel({
    required this.cityName,
    required this.main,
    required this.description,
    required this.temp,
    required this.feelsLike,
    required this.minTemp,
    required this.maxTemp,
    required this.humidity,
    required this.pressure,
    required this.cloudiness,
    required this.windSpeed,
    required this.windDeg,
    required this.visibility,
    required this.rainVolume,
    required this.sunrise,
    required this.sunset,
    required this.localTime,
    required this.isDay,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    final int timezoneOffset = json['timezone']; // seconds

    DateTime sunrise = DateTime.fromMillisecondsSinceEpoch(
      json['sys']['sunrise'] * 1000,
      isUtc: true,
    ).add(Duration(seconds: timezoneOffset));

    DateTime sunset = DateTime.fromMillisecondsSinceEpoch(
      json['sys']['sunset'] * 1000,
      isUtc: true,
    ).add(Duration(seconds: timezoneOffset));

    DateTime localTime =
    DateTime.now().toUtc().add(Duration(seconds: timezoneOffset));

    bool isDay = localTime.isAfter(sunrise) && localTime.isBefore(sunset);

    return WeatherModel(
      cityName: json['name'],
      main: json['weather'][0]['main'],
      description: json['weather'][0]['description'],
      temp: (json['main']['temp'] as num).toDouble(),
      feelsLike: (json['main']['feels_like'] as num).toDouble(),
      minTemp: (json['main']['temp_min'] as num).toDouble(),
      maxTemp: (json['main']['temp_max'] as num).toDouble(),
      humidity: json['main']['humidity'],
      pressure: json['main']['pressure'],
      cloudiness: json['clouds']['all'] ?? 0,
      windSpeed: (json['wind']['speed'] as num).toDouble(),
      windDeg: json['wind']['deg'] ?? 0,
      visibility: (json['visibility'] ?? 0) / 1000,
      rainVolume: (json['rain']?['1h'] as num?)?.toDouble() ?? 0.0,
      sunrise: sunrise,
      sunset: sunset,
      localTime: localTime,
      isDay: isDay,
    );
  }

}

class HourlyWeather {
  final DateTime time;
  final double temp;
  final String icon;
  final int cloudiness;
  final double pop;
  final double rain;

  HourlyWeather({
    required this.time,
    required this.temp,
    required this.icon,
    required this.cloudiness,
    required this.pop,
    required this.rain,
  });

  factory HourlyWeather.fromJson(Map<String, dynamic> json) {
    return HourlyWeather(
      time: DateTime.parse(json['dt_txt']),
      temp: (json['main']['temp'] as num).toDouble(),
      icon: json['weather'][0]['icon'],
      cloudiness: json['clouds']['all'] ?? 0,
      pop: (json['pop'] ?? 0).toDouble(),
      rain: (json['rain']?['3h'] as num?)?.toDouble() ?? 0.0,
    );
  }

  String get formattedTime => formatTimeAMPM(time);
}

class DailyWeather {
  final DateTime date;
  final double minTemp;
  final double maxTemp;
  final String main;
  final String icon;

  DailyWeather({
    required this.date,
    required this.minTemp,
    required this.maxTemp,
    required this.main,
    required this.icon,
  });

  factory DailyWeather.fromJson(Map<String, dynamic> json) {
    return DailyWeather(
      date: DateTime.parse(json['dt_txt']),
      minTemp: (json['main']['temp_min'] as num).toDouble(),
      maxTemp: (json['main']['temp_max'] as num).toDouble(),
      main: json['weather'][0]['main'],
      icon: json['weather'][0]['icon'],
    );
  }
}