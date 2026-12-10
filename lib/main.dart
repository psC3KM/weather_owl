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
      body: Padding(
        padding: EdgeInsets.all(24),
        child: Column(
        mainAxisAlignment: .spaceEvenly,
        crossAxisAlignment: .center,
        children: [
          Text(
          'Москва',
          style: TextStyle(
            fontSize: 20,
            color: Color(0xFF343A35),
          ),
        ),
          Text(
          '18°',
          style: TextStyle(
            fontSize: 64,
            color: Color(0xFF343A35),
          ),
        ),
          Text(
          'Переменная облачность',
          style: TextStyle(
            fontSize: 16,
            color: Color(0xFF737C73),
          ),
        ),
          Container(
            width: 200,
            height: 200,
            padding: EdgeInsets.all(8),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: Color(0xFFE8E5D8),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: Color(0xFFD8D5C8),
                width: 1,
              ),
            ),
            child: Icon(
              Icons.cloud,
              size: 80,
              color: Color(0xFF82977C),
            ),
          ),  
        ],
      ),
      ),
    );
  }
}
