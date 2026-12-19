class Weather {
  final double temperature;
  final int humidity;
  final double apparentTemperature;
  final double windSpeed;
  final double precipitation;
  final int weatherCode;

  // Дополнительные погодные показатели.
  final double uvIndex;
  final int precipitationProbability;
  final double? airQualityIndex;

  Weather({
    required this.temperature,
    required this.humidity,
    required this.apparentTemperature,
    required this.windSpeed,
    required this.precipitation,
    required this.weatherCode,
    required this.uvIndex,
    required this.precipitationProbability,
    required this.airQualityIndex,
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

  // Текстовая оценка УФ-индекса.
  String get uvDescription {
    return switch (uvIndex) {
      < 3 => 'Низкий',
      < 6 => 'Умеренный',
      < 8 => 'Высокий',
      < 11 => 'Очень высокий',
      _ => 'Экстремальный',
    };
  }

  // Текстовая оценка качества воздуха (European AQI).
  String get airQualityDescription {
    if (airQualityIndex == null) {
      return 'Нет данных';
    }

    return switch (airQualityIndex!) {
      < 20 => 'Хорошее',
      < 40 => 'Удовлетворительное',
      < 60 => 'Умеренное',
      < 80 => 'Плохое',
      < 100 => 'Очень плохое',
      _ => 'Крайне плохое',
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
