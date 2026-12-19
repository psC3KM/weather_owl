
import 'package:material_ui/material_ui.dart';

import '../models/weather.dart';
import '../services/weather_service.dart';

class ForecastScreen extends StatefulWidget {
  const ForecastScreen({super.key});

  @override
  State<ForecastScreen> createState() => _ForecastScreenState();
}

class _ForecastScreenState extends State<ForecastScreen> {
  late final Future<List<DailyForecast>> forecastFuture;

  @override
  void initState() {
    super.initState();
    forecastFuture = WeatherService().getForecast();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Прогноз на 7 дней'),
      ),
      body: FutureBuilder<List<DailyForecast>>(
        future: forecastFuture,
        builder: (context, snapshot) {
          // Пока данные загружаются.
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          // Если произошла ошибка.
          if (snapshot.hasError) {
            return const Center(
              child: Text('Не удалось загрузить прогноз'),
            );
          }

          // Получаем список прогноза.
          final forecast = snapshot.data!;

          // Выводим каждый день.
          return ListView.builder(
            itemCount: forecast.length,
            itemBuilder: (context, index) {
              final day = forecast[index];

              return ListTile(
                title: Text(
                  '${day.date.day}.${day.date.month}.${day.date.year}',
                ),
                subtitle: Text(
                  '${day.description} · Осадки: '
                  '${day.precipitationProbability}%',
                ),
                trailing: Text(
                  '${day.maxTemperature.round()}° / '
                  '${day.minTemperature.round()}°',
                ),
              );
            },
          );
        },
      ),
    );
  }
}
