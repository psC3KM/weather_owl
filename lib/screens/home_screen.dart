import 'package:material_ui/material_ui.dart';

import '../models/weather.dart';
import '../services/weather_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Weather? weather;

  // Показывает, выполняется ли загрузка погоды.
  bool isLoading = false;

  @override
  void initState() {
    super.initState();

    loadWeather();
  }

  // Показываем уведомление в верхней части экрана.
  void showNotification(String message, {required bool isSuccess}) {
    final messenger = ScaffoldMessenger.of(context);

    // Убираем предыдущее уведомление, если оно есть.
    messenger.hideCurrentMaterialBanner();

    messenger.showMaterialBanner(
      MaterialBanner(
        content: Row(
          children: [
            Icon(
              isSuccess ? Icons.check_circle : Icons.cancel,
              color: isSuccess
                  ? const Color(0xFF55845A)
                  : const Color(0xFFC45B55),
            ),
            const SizedBox(width: 10),
            Expanded(child: Text(message)),
          ],
        ),
        backgroundColor: const Color(0xFFE8E5D8),
        actions: [
          TextButton(
            onPressed: messenger.hideCurrentMaterialBanner,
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

  // Загружаем погоду.
  Future<void> loadWeather({bool showSuccessMessage = false}) async {
    // Не допускаем повторную загрузку.
    if (isLoading) return;

    setState(() {
      isLoading = true;
    });

    try {
      print('Начинаем загрузку погоды');

      final result = await WeatherService().getWeather();

      print('Погода получена');

      if (!mounted) return;

      setState(() {
        weather = result;
      });

      // Сообщение об успешном обновлении.
      if (showSuccessMessage) {
        showNotification('Погода обновлена', isSuccess: true);
      }
    } catch (error) {
      if (!mounted) return;

      showNotification('Не удалось обновить погоду', isSuccess: false);

      print('Ошибка загрузки погоды: $error');
    } finally {
      if (mounted) {
        setState(() {
          isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: .start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Название города и дата.
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Курск',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF343A35),
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Сегодня',
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF737C73),
                          ),
                        ),
                      ],
                    ),
                    IconButton(
                      onPressed: isLoading
                          ? null
                          : () => loadWeather(showSuccessMessage: true),
                      icon: isLoading
                          ? const SizedBox(
                              width: 22,
                              height: 22,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Color(0xFF82977C),
                              ),
                            )
                          : const Icon(
                              Icons.refresh,
                              color: Color(0xFF737C73),
                              size: 26,
                            ),
                      tooltip: 'Обновить погоду',
                    ),
                  ],
                ),

                const SizedBox(height: 28),

                // Температура и небольшая иконка погоды.
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            weather == null
                                ? '--°'
                                : '${weather!.temperature.round()}°',
                            style: const TextStyle(
                              fontSize: 76,
                              fontWeight: FontWeight.w300,
                              color: Color(0xFF343A35),
                            ),
                          ),
                          Text(
                            weather == null
                                ? 'Загрузка погоды...'
                                : weather!.description,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF343A35),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.cloud, size: 64, color: Color(0xFF82977C)),
                  ],
                ),

                const SizedBox(height: 12),

                // Ощущаемая температура.
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    weather == null
                        ? 'Ощущается как --°'
                        : 'Ощущается как ${weather!.apparentTemperature.round()}°',
                    style: const TextStyle(
                      fontSize: 16,
                      color: Color(0xFF737C73),
                    ),
                  ),
                ),

                const SizedBox(height: 28),

                // Карточки с показателями.
                GridView.count(
                  crossAxisCount: 2,
                  childAspectRatio: 1.3,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  children: [
                    // Карточка «Ветер».
                    _buildWeatherCard(
                      icon: Icons.air,
                      title: 'Ветер',
                      value: weather == null
                          ? '-- км/ч'
                          : '${weather!.windSpeed.round()} км/ч',
                    ),

                    // Карточка «Влажность».
                    _buildWeatherCard(
                      icon: Icons.water_drop_outlined,
                      title: 'Влажность',
                      value: weather == null ? '--%' : '${weather!.humidity}%',
                    ),

                    // Карточка «УФ-индекс».
                    _buildWeatherCard(
                      icon: Icons.wb_sunny_outlined,
                      title: 'УФ-индекс',
                      value: weather == null
                          ? '--'
                          : '${weather!.uvIndex.round()} · ${weather!.uvDescription}',
                    ),

                    // Карточка «Осадки».
                    _buildWeatherCard(
                      icon: Icons.umbrella_outlined,
                      title: 'Осадки',
                      value: weather == null
                          ? '--%'
                          : '${weather!.precipitationProbability}%',
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Качество воздуха.
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8E5D8),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.air, color: Color(0xFF82977C), size: 28),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Качество воздуха',
                              style: TextStyle(
                                fontSize: 15,
                                color: Color(0xFF737C73),
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              weather?.airQualityDescription ?? 'Нет данных',
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF343A35),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        weather?.airQualityIndex == null
                            ? '--'
                            : 'AQI ${weather!.airQualityIndex!.round()}',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF343A35),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 28),

                // Источники погодных данных.
                const Column(
                  children: [
                    Text(
                      'Источник данных о погоде: Open-Meteo',
                      style: TextStyle(fontSize: 13, color: Color(0xFF858A80)),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 4),
                    Text(
                      'Источник данных о качестве воздуха: CAMS ENSEMBLE',
                      style: TextStyle(fontSize: 13, color: Color(0xFF858A80)),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Создаём карточку погодного показателя.
  Widget _buildWeatherCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFE8E5D8),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFF82977C), size: 24),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(fontSize: 15, color: Color(0xFF737C73)),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w600,
              color: Color(0xFF343A35),
            ),
          ),
        ],
      ),
    );
  }
}
