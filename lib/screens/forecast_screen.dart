import 'package:material_ui/material_ui.dart';

import '../models/weather.dart';
import '../services/weather_service.dart';

class ForecastScreen extends StatefulWidget {
  const ForecastScreen({super.key});

  @override
  State<ForecastScreen> createState() => _ForecastScreenState();
}

class _ForecastScreenState extends State<ForecastScreen> {
  // Цвета оформления.
  static const Color backgroundColor = Color(0xFFF5F1E6);
  static const Color cardColor = Color(0xFFE8E5D8);
  static const Color textColor = Color(0xFF343A35);
  static const Color secondaryTextColor = Color(0xFF737C73);
  static const Color accentColor = Color(0xFF82977C);

  // Данные прогноза.
  List<DailyForecast>? forecast;

  // Состояние загрузки и ошибки.
  bool isLoading = false;
  bool hasError = false;

  @override
  void initState() {
    super.initState();
    loadForecast();
  }

  // Загрузка прогноза.
  Future<void> loadForecast({bool showSuccessMessage = false}) async {
    if (isLoading) return;

    setState(() {
      isLoading = true;
      hasError = false;
    });

    try {
      final newForecast = await WeatherService().getForecast();

      if (!mounted) return;

      setState(() {
        forecast = newForecast;
      });

      if (showSuccessMessage) {
        showNotification('Прогноз обновлён', isSuccess: true);
      }
    } catch (error) {
      if (!mounted) return;

      setState(() {
        hasError = forecast == null;
      });

      if (showSuccessMessage) {
        showNotification('Не удалось обновить прогноз', isSuccess: false);
      }
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  // Показываем уведомление.
  void showNotification(String message, {required bool isSuccess}) {
    final messenger = ScaffoldMessenger.of(context);

    messenger.hideCurrentMaterialBanner();

    messenger.showMaterialBanner(
      MaterialBanner(
        content: Text(message),
        leading: Icon(
          isSuccess ? Icons.check_circle : Icons.cancel,
          color: isSuccess ? Colors.green : Colors.red,
        ),
        backgroundColor: isSuccess
            ? const Color(0xFFE4EBDD)
            : const Color(0xFFF5DEDA),
        actions: [
          TextButton(
            onPressed: () {
              messenger.hideCurrentMaterialBanner();
            },
            child: const Text('Закрыть'),
          ),
        ],
      ),
    );

    // Автоматически скрываем уведомление через 2 секунды.
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        messenger.hideCurrentMaterialBanner();
      }
    });
  }

  // Название дня недели.
  String getWeekday(DateTime date, int index) {
    if (index == 0) {
      return 'Сегодня';
    }

    return switch (date.weekday) {
      DateTime.monday => 'Понедельник',
      DateTime.tuesday => 'Вторник',
      DateTime.wednesday => 'Среда',
      DateTime.thursday => 'Четверг',
      DateTime.friday => 'Пятница',
      DateTime.saturday => 'Суббота',
      DateTime.sunday => 'Воскресенье',
      _ => '',
    };
  }

  // Иконка в зависимости от погодных условий.
  IconData getWeatherIcon(int weatherCode) {
    return switch (weatherCode) {
      0 => Icons.wb_sunny_outlined,
      1 || 2 => Icons.cloud_queue,
      3 => Icons.cloud,
      45 || 48 => Icons.cloud_outlined,
      51 || 53 || 55 || 56 || 57 => Icons.grain,
      61 || 63 || 65 || 66 || 67 => Icons.water_drop_outlined,
      71 || 73 || 75 || 77 || 85 || 86 => Icons.ac_unit,
      80 || 81 || 82 => Icons.water,
      95 || 96 || 99 => Icons.thunderstorm,
      _ => Icons.cloud_outlined,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,

      appBar: AppBar(
        title: const Text(
          'Прогноз на 7 дней',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
            color: textColor,
          ),
        ),
        backgroundColor: backgroundColor,
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: IconButton(
              onPressed: isLoading
                  ? null
                  : () => loadForecast(showSuccessMessage: true),
              icon: isLoading
                  ? const SizedBox(
                      width: 28,
                      height: 28,
                      child: CircularProgressIndicator(strokeWidth: 2.5),
                    )
                  : const Icon(Icons.refresh, size: 28),
              color: accentColor,
              tooltip: 'Обновить прогноз',
            ),
          ),
        ],
      ),

      body: forecast == null
          ? Center(
              child: isLoading
                  ? const CircularProgressIndicator()
                  : const Text('Не удалось загрузить прогноз'),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: forecast!.length,
              itemBuilder: (context, index) {
                final day = forecast![index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: cardColor,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // День недели и дата.
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            getWeekday(day.date, index),
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: textColor,
                            ),
                          ),
                          Text(
                            '${day.date.day}.${day.date.month}',
                            style: const TextStyle(
                              fontSize: 14,
                              color: secondaryTextColor,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      // Иконка, описание и температура.
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(
                            getWeatherIcon(day.weatherCode),
                            size: 38,
                            color: accentColor,
                          ),
                          const SizedBox(width: 12),

                          // Описание и вероятность осадков.
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  day.description,
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,
                                    color: textColor,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'Осадки: ${day.precipitationProbability}%',
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: secondaryTextColor,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(width: 8),

                          // Максимальная и минимальная температура.
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                '${day.maxTemperature.round()}°',
                                style: const TextStyle(
                                  fontSize: 26,
                                  fontWeight: FontWeight.w600,
                                  color: textColor,
                                ),
                              ),
                              Text(
                                '${day.minTemperature.round()}°',
                                style: const TextStyle(
                                  fontSize: 18,
                                  color: secondaryTextColor,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
