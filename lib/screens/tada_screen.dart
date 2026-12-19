import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'eating_screen.dart';

class TadaScreen extends StatefulWidget {
  const TadaScreen({super.key});

  @override
  State<TadaScreen> createState() => _TadaScreenState();
}

class _TadaScreenState extends State<TadaScreen> {
  final FlutterTts tts = FlutterTts();

  @override
  void initState() {
    super.initState();
    tts.setLanguage('pt-BR');
    tts.setSpeechRate(0.45);
    tts.speak(
      'Tcharam! Nosso frango frito está pronto! Parabéns!',
    );
  }

  @override
  void dispose() {
    tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/backgrounds/tada_bg.png',
            fit: BoxFit.cover,
          ),
          Container(
            color: Colors.white.withValues(alpha: 0.15),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'TCHARAM!',
                style: TextStyle(
                  fontSize: 38,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepOrange,
                ),
              ),
              const SizedBox(height: 20),
              Image.asset(
                'assets/foods/fried_chicken_plate.png',
                height: 240,
                fit: BoxFit.contain,
              ),
              const SizedBox(height: 20),
              const Text(
                'O FRANGO FRITO ESTÁ PRONTO!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 25),
              Image.asset(
                'assets/chef_kids_arthur_and_mikaelly/arthur_happy.png',
                height: 130,
              ),
              ElevatedButton(
                onPressed: () {
                  tts.stop();

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const EatingScreen(),
                    ),
                  );
                },
                child: const Text(
                  'VAMOS COMER!',
                  style: TextStyle(fontSize: 20),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
