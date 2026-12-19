
import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/weather.dart';

class WeatherService {
  // Координаты Курска.
  static const double latitude = 51.7373;
  static const double longitude = 36.1874;

  // Получение актуальной погоды.
  Future<Weather> getWeather() async {
    final url = Uri.parse(
      'https://api.open-meteo.com/v1/forecast'
      '?latitude=$latitude'
      '&longitude=$longitude'
      '&current=temperature_2m,relative_humidity_2m,apparent_temperature,is_day,precipitation,weather_code,wind_speed_10m'
      '&hourly=uv_index,precipitation_probability'
      '&timezone=Europe%2FMoscow',
    );

    final response = await http.get(url);

    if (response.statusCode != 200) {
      throw Exception('Ошибка загрузки погоды: ${response.statusCode}');
    }

    final data = jsonDecode(response.body);

    // Текущие погодные данные.
    final current = data['current'];

    final temperature = current['temperature_2m'];
    final humidity = current['relative_humidity_2m'];
    final apparentTemperature = current['apparent_temperature'];
    final windSpeed = current['wind_speed_10m'];
    final precipitation = current['precipitation'];
    final weatherCode = current['weather_code'];

    // Почасовые данные.
    final hourly = data['hourly'];
    final hourlyTimes = hourly['time'] as List;

    // Находим ближайший час к текущему времени.
    final currentTime = DateTime.parse(current['time']);

    int currentHourIndex = 0;
    Duration smallestDifference = const Duration(days: 1);

    for (int i = 0; i < hourlyTimes.length; i++) {
      final hourTime = DateTime.parse(hourlyTimes[i]);
      final difference = hourTime.difference(currentTime).abs();

      if (difference < smallestDifference) {
        smallestDifference = difference;
        currentHourIndex = i;
      }
    }

    final uvIndex = hourly['uv_index'][currentHourIndex];
    final precipitationProbability =
        hourly['precipitation_probability'][currentHourIndex];

    // Получаем качество воздуха.
    final airQualityIndex = await getAirQualityIndex();

    // Создаём объект погоды.
    return Weather(
      temperature: (temperature as num).toDouble(),
      humidity: (humidity as num).toInt(),
      apparentTemperature: (apparentTemperature as num).toDouble(),
      windSpeed: (windSpeed as num).toDouble(),
      precipitation: (precipitation as num).toDouble(),
      weatherCode: (weatherCode as num).toInt(),
      uvIndex: (uvIndex as num).toDouble(),
      precipitationProbability: (precipitationProbability as num).toInt(),
      airQualityIndex: airQualityIndex,
    );
  }

  // Получение качества воздуха.
  Future<double?> getAirQualityIndex() async {
    try {
      final url = Uri.parse(
        'https://air-quality-api.open-meteo.com/v1/air-quality'
        '?latitude=$latitude'
        '&longitude=$longitude'
        '&current=european_aqi'
        '&timezone=Europe%2FMoscow',
      );

      final response = await http.get(url);

      if (response.statusCode != 200) {
        return null;
      }

      final data = jsonDecode(response.body);
      final airQuality = data['current']['european_aqi'];

      if (airQuality == null) {
        return null;
      }

      return (airQuality as num).toDouble();
    } catch (error) {
      print('Ошибка загрузки качества воздуха: $error');
      return null;
    }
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
    final precipitationProbabilities =
        daily['precipitation_probability_max'];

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
