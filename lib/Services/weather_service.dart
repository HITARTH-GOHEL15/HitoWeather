import 'dart:convert';
import 'package:http/http.dart' as http;

class WeatherServices {
  static const String _apikey = "07f663ef14d62d43c4419f19a83d44af";
  static Future<Map<String, dynamic>> getCurrentWeather( double lat, double lon) async{
    final url =  "https://api.openweathermap.org/data/2.5/weather?lat=$lat&lon=$lon&units=metric&appid=$_apikey";
    final response = await http.get(Uri.parse(url));
    return jsonDecode(response.body);
  }
  static Future<Map<String,dynamic>> getForecast(
      double lat,double lon) async {
    final url =     "https://api.openweathermap.org/data/2.5/forecast?lat=$lat&lon=$lon&units=metric&appid=$_apikey";
    final response = await http.get(Uri.parse(url));
    return jsonDecode(response.body);
  }
  static Future<Map<String, dynamic>> getCurrentWeatherByCity(String city) async {
    final url =
        "https://api.openweathermap.org/data/2.5/weather?q=$city&units=metric&appid=$_apikey";
    final res = await http.get(Uri.parse(url));
    return jsonDecode(res.body);
  }

  static Future<Map<String, dynamic>> getForecastByCity(String city) async {
    final url =
        "https://api.openweathermap.org/data/2.5/forecast?q=$city&units=metric&appid=$_apikey";
    final res = await http.get(Uri.parse(url));
    return jsonDecode(res.body);
  }

}