import '../models/weather.dart';

import 'dart:convert';

import 'package:http/http.dart' as http;

class WeatherService {
  // Получение актуальной погоды.
  Future<Weather> getWeather() async {
    final url = Uri.parse(
      'https://api.open-meteo.com/v1/forecast'
      '?latitude=51.7373'
      '&longitude=36.1874'
      '&current=temperature_2m,relative_humidity_2m,apparent_temperature,is_day,precipitation,weather_code,wind_speed_10m'
      '&timezone=Europe%2FMoscow',
    );

    final response = await http.get(url);
    print('Status code: ${response.statusCode}');
    print('Response body: ${response.body}');

    final data = jsonDecode(response.body);
    final temperature = data['current']['temperature_2m'];
    print('Temperature: $temperature °C');

    final humidity = data['current']['relative_humidity_2m'];
    final apparentTemperature = data['current']['apparent_temperature'];
    print('Humidity: $humidity %');
    print('Feels like: $apparentTemperature °C');

    final windSpeed = data['current']['wind_speed_10m'];
    final precipitation = data['current']['precipitation'];
    final weatherCode = data['current']['weather_code'];
    print('Wind speed: $windSpeed km/h');
    print('Precipitation: $precipitation mm');
    print('Weather code: $weatherCode');

    final weather = Weather(
      temperature: temperature,
      humidity: humidity,
      apparentTemperature: apparentTemperature,
      windSpeed: windSpeed,
      precipitation: precipitation,
      weatherCode: weatherCode,
    );

    print('Weather object created: ${weather.temperature}');

    print(temperature.runtimeType);
    print(humidity.runtimeType);
    print(apparentTemperature.runtimeType);
    print(windSpeed.runtimeType);
    print(precipitation.runtimeType);
    print(weatherCode.runtimeType);

    return weather;
  }

  // Прогноз на 7 дней.
  Future<List<DailyForecast>> getForecast() async {
    final url = Uri.parse(
      'https://api.open-meteo.com/v1/forecast'
      '?latitude=51.7373'
      '&longitude=36.1874'
      '&daily=weather_code,temperature_2m_max,temperature_2m_min,precipitation_probability_max'
      '&forecast_days=7'
      '&timezone=Europe%2FMoscow',
    );

    final response = await http.get(url);

    final data = jsonDecode(response.body);

    // Ежедневные данные прогноза.
    final daily = data['daily'];

    // Отдельные показатели.
    final dates = daily['time'];
    final maxTemperatures = daily['temperature_2m_max'];
    final minTemperatures = daily['temperature_2m_min'];
    final weatherCodes = daily['weather_code'];
    final precipitationProbabilities = daily['precipitation_probability_max'];

    // Пустой список для хранения прогноза.
    final List<DailyForecast> forecast = [];

    // Перебираем 7 дней прогноза.
    for (int i = 0; i < dates.length; i++) {
      final dayForecast = DailyForecast(
        date: DateTime.parse(dates[i]),
        maxTemperature: maxTemperatures[i],
        minTemperature: minTemperatures[i],
        weatherCode: weatherCodes[i],
        precipitationProbability: precipitationProbabilities[i] ?? 0,
      );

      forecast.add(dayForecast);
    }

    return forecast;
  }
}
