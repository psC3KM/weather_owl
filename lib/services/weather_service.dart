import '../models/weather.dart';

import 'dart:convert';

import 'package:http/http.dart' as http;

class WeatherService {
  // Метод для получения погоды.
  Future<Weather> getWeather() async {
    // Создаём URL-адрес запроса к Open-Meteo.
    final url = Uri.parse(
      'https://api.open-meteo.com/v1/forecast'
      '?latitude=51.7373'
      '&longitude=36.1874'
      '&current=temperature_2m,relative_humidity_2m,apparent_temperature,is_day,precipitation,weather_code,wind_speed_10m'
      '&timezone=Europe%2FMoscow',
    );

    // Отправляем GET-запрос и ожидаем ответ от сервера.
    final response = await http.get(url);
    print('Status code: ${response.statusCode}');
    print('Response body: ${response.body}');

    // Добавляем показатели температуры.
    final data = jsonDecode(response.body);
    final temperature = data['current']['temperature_2m'];
    print('Temperature: $temperature °C');

    // Добавляем показатели влажности воздуха.
    final humidity = data['current']['relative_humidity_2m'];
    final apparentTemperature = data['current']['apparent_temperature'];
    print('Humidity: $humidity %');
    print('Feels like: $apparentTemperature °C');

    // Добавляем показатели: скорость ветра, количество осадков и погодный код.
    final windSpeed = data['current']['wind_speed_10m'];
    final precipitation = data['current']['precipitation'];
    final weatherCode = data['current']['weather_code'];
    print('Wind speed: $windSpeed km/h');
    print('Precipitation: $precipitation mm');
    print('Weather code: $weatherCode');

    //Создаём объект с погодными данными.
    final weather = Weather(
      temperature: temperature,
      humidity: humidity,
      apparentTemperature: apparentTemperature,
      windSpeed: windSpeed,
      precipitation: precipitation,
      weatherCode: weatherCode,
    );

    print('Weather object created: ${weather.temperature}');

    // Проверяем типы полученных данных.
    print(temperature.runtimeType);
    print(humidity.runtimeType);
    print(apparentTemperature.runtimeType);
    print(windSpeed.runtimeType);
    print(precipitation.runtimeType);
    print(weatherCode.runtimeType);
    return weather;
  }
}
