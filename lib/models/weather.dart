
class Weather {
  final double temperature;
  final int humidity;
  final double apparentTemperature;
  final double windSpeed;
  final double precipitation;
  final int weatherCode;

  Weather({
    required this.temperature,
    required this.humidity,
    required this.apparentTemperature,
    required this.windSpeed,
    required this.precipitation,
    required this.weatherCode,
  });

  // Текстовое описание текущей погоды.
  String get description {
    return switch (weatherCode) {
      0 => 'Ясно',
      1 => 'Преимущественно ясно',
      2 => 'Переменная облачность',
      3 => 'Пасмурно',
      45 || 48 => 'Туман',
      51 || 53 || 55 => 'Морось',
      56 || 57 => 'Ледяная морось',
      61 => 'Небольшой дождь',
      63 => 'Умеренный дождь',
      65 => 'Сильный дождь',
      66 || 67 => 'Ледяной дождь',
      71 => 'Небольшой снег',
      73 => 'Умеренный снег',
      75 => 'Сильный снег',
      77 => 'Снежная крупа',
      80 => 'Небольшой ливень',
      81 => 'Умеренный ливень',
      82 => 'Сильный ливень',
      85 || 86 => 'Снегопад',
      95 => 'Гроза',
      96 || 99 => 'Гроза с градом',
      _ => 'Неизвестные условия',
    };
  }
}

class DailyForecast {
  final DateTime date;
  final double maxTemperature;
  final double minTemperature;
  final int weatherCode;
  final int precipitationProbability;

  DailyForecast({
    required this.date,
    required this.maxTemperature,
    required this.minTemperature,
    required this.weatherCode,
    required this.precipitationProbability,
  });

  // Текстовое описание погоды.
  String get description {
    return switch (weatherCode) {
      0 => 'Ясно',
      1 => 'Преимущественно ясно',
      2 => 'Переменная облачность',
      3 => 'Пасмурно',
      45 || 48 => 'Туман',
      51 || 53 || 55 => 'Морось',
      56 || 57 => 'Ледяная морось',
      61 => 'Небольшой дождь',
      63 => 'Умеренный дождь',
      65 => 'Сильный дождь',
      66 || 67 => 'Ледяной дождь',
      71 => 'Небольшой снег',
      73 => 'Умеренный снег',
      75 => 'Сильный снег',
      77 => 'Снежная крупа',
      80 => 'Небольшой ливень',
      81 => 'Умеренный ливень',
      82 => 'Сильный ливень',
      85 || 86 => 'Снегопад',
      95 => 'Гроза',
      96 || 99 => 'Гроза с градом',
      _ => 'Неизвестные условия',
    };
  }
}
