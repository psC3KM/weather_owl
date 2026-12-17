import 'package:http/http.dart' as http; // Подключаем библиотеку для HTTP-запросов

class WeatherService {
    // Метод для получения погоды.
  Future<void> getWeather() async {
    
    // Создаём URL-адерс запроса к Open-Meteo.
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
  }
}