import 'package:material_ui/material_ui.dart';

import 'models/weather.dart';
import 'services/weather_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Weather Owl',
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: const Color(0xFF82977C)),
        scaffoldBackgroundColor: const Color(0xFFF5F1E6),
      ),
      home: const MyHomePage(title: 'Weather Owl'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  Weather? weather;

  @override
  void initState() {
    super.initState();

    loadWeather();
  }

  // Загружаем погоду.
  Future<void> loadWeather() async {
    print('Начинаем загрузку погоды');

    final result = await WeatherService().getWeather();

    print('Погода получена');

    setState(() {
      weather = result;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: .start,
              crossAxisAlignment: .center,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Моё местоположение',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF343A35),
                          ),
                        ),
                        const SizedBox(height: 4),
                        const Text(
                          'Сегодня',
                          style: TextStyle(
                            fontSize: 12,
                            color: Color(0xFF858A80),
                          ),
                        ),
                      ],
                    ),
                    const Icon(
                      Icons.location_on_outlined,
                      color: Color(0xFF737C73),
                      size: 24,
                    ),
                  ],
                ),
                Text(
                  weather == null ? '--°' : '${weather!.temperature.round()}°',
                  style: TextStyle(
                    fontSize: 64,
                    fontWeight: FontWeight.w300,
                    color: Color(0xFF343A35),
                  ),
                ),
                Text(
                  'Переменная облачность',
                  style: TextStyle(fontSize: 16, color: Color(0xFF737C73)),
                ),
                Container(
                  width: 200,
                  height: 200,
                  padding: EdgeInsets.all(8),
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: Color(0xFFE8E5D8),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: Color(0xFFD8D5C8), width: 1),
                  ),
                  child: Icon(Icons.cloud, size: 80, color: Color(0xFF82977C)),
                ),
                Column(
                  children: [
                    Text(
                      'Сегодня ожидается переменная облачность.',
                      style: TextStyle(fontSize: 14, color: Color(0xFF737C73)),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 8),
                    Text(
                      weather == null
                          ? 'Ощущаемая температура: --°'
                          : 'Ощущается как ${weather!.apparentTemperature.round()}°',
                      style: TextStyle(fontSize: 14, color: Color(0xFF858A80)),
                    ),
                  ],
                ),
                GridView.count(
                  crossAxisCount: 2,
                  childAspectRatio: 1.3,
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  children: [
                    // Карточка «Ветер»
                    Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Color(0xFFE8E5D8),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.air, color: Color(0xFF82977C), size: 24),
                          SizedBox(height: 12),
                          Text(
                            'Ветер',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF737C73),
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            weather == null
                                ? '-- км/ч'
                                : '${weather!.windSpeed.round()} км/ч',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF343A35),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Карточка «Влажность»
                    Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Color(0xFFE8E5D8),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.water_drop_outlined,
                            color: Color(0xFF82977C),
                            size: 24,
                          ),
                          SizedBox(height: 12),
                          Text(
                            'Влажность',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF737C73),
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            weather == null ? '--%' : '${weather!.humidity}%',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF343A35),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Карточка «УФ-индекс»
                    Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Color(0xFFE8E5D8),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.wb_sunny_outlined,
                            color: Color(0xFF82977C),
                            size: 24,
                          ),
                          SizedBox(height: 12),
                          Text(
                            'УФ-индекс',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF737C73),
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            '3',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF343A35),
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Карточка «Осадки»
                    Container(
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Color(0xFFE8E5D8),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(Icons.water, color: Color(0xFF82977C), size: 24),
                          SizedBox(height: 12),
                          Text(
                            'Осадки',
                            style: TextStyle(
                              fontSize: 14,
                              color: Color(0xFF737C73),
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            '20%',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF343A35),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 16),

                // Блок «Качество воздуха»
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Color(0xFFE8E5D8),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.eco_outlined,
                        color: Color(0xFF82977C),
                        size: 28,
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Качество воздуха',
                              style: TextStyle(
                                fontSize: 14,
                                color: Color(0xFF737C73),
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Хорошее',
                              style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF343A35),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        'AQI 32',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF343A35),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
