import 'package:material_ui/material_ui.dart';
// ignore: unused_import
import 'data/coffee_data.dart';
// ignore: unused_import
import 'models/coffee.dart';
import 'pages/home_page.dart';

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

