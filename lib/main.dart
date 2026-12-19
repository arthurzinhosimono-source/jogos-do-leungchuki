import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const FriedChickenGame());
}

class FriedChickenGame extends StatelessWidget {
  const FriedChickenGame({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Como preparar frango frito',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.orange,
        ),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}
