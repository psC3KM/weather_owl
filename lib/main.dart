import 'package:material_ui/material_ui.dart';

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
        colorScheme: .fromSeed(
          seedColor: const Color(0xFF82977C),
      ),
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: const Column(
        mainAxisAlignment: .center,
        crossAxisAlignment: .center,
        children: [
          Text('Москва'),
          SizedBox(height: 20),
          Text(
          '18°',
          style: TextStyle(
            fontSize: 64,
            color: Color(0xFF343A35),
          ),
        ),
          SizedBox(height: 20),
          Text('Переменная облачность'),
        ],
      ),
    );
  }
}
