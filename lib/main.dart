import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  final List<Map<String, String>> coffees = const [
    {
      'name': 'Latte',
      'price': 'Rs. 650',
      'image': 'lib/images/coffee-latte.png',
    },
    {
      'name': 'Espresso',
      'price': 'Rs. 450',
      'image': 'lib/images/espresso.png',
    },
    {
      'name': 'Iced Coffee',
      'price': 'Rs. 550',
      'image': 'lib/images/ice-coffee.png',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Coffee Shop'),
        backgroundColor: Colors.brown,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: coffees.length,
        itemBuilder: (context, index) {
          final coffee = coffees[index];
          return ListTile(
            leading: Image.asset(coffee['image']!, width: 80, height: 80, fit: BoxFit.contain,),
            title: Text(coffee['name']!),
            subtitle: Text(coffee['price']!),
          );
        },
      ),
    );
  }
}
