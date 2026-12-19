import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'home_screen.dart';

class EatingScreen extends StatefulWidget {
  const EatingScreen({super.key});

  @override
  State<EatingScreen> createState() => _EatingScreenState();
}

class _EatingScreenState extends State<EatingScreen> {
  final FlutterTts tts = FlutterTts();

  @override
  void initState() {
    super.initState();
    tts.setLanguage('pt-BR');
    tts.setSpeechRate(0.45);
    tts.speak(
      'Que delícia! Nosso frango frito ficou muito bonito! '
      'Obrigado por cozinhar conosco!',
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
            'assets/backgrounds/eating_bg.png',
            fit: BoxFit.cover,
          ),
          Container(
            color: Colors.white.withValues(alpha: 0.15),
          ),
          SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'HORA DE COMER!',
                  style: TextStyle(
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepOrange,
                  ),
                ),
                const SizedBox(height: 20),
                Image.asset(
                  'assets/foods/fried_chicken_plate.png',
                  height: 220,
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Image.asset(
                      'assets/chef_kids_arthur_and_mikaelly/arthur_happy.png',
                      height: 150,
                    ),
                    Image.asset(
                      'assets/chef_kids_arthur_and_mikaelly/mikaelly_happy.png',
                      height: 150,
                    ),
                  ],
                ),
                const Padding(
                  padding: EdgeInsets.all(20),
                  child: Text(
                    'Parabéns! Você completou '
                    'Como preparar frango frito!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    tts.stop();

                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const HomeScreen(),
                      ),
                      (route) => false,
                    );
                  },
                  icon: const Icon(Icons.refresh),
                  label: const Text(
                    'JOGAR NOVAMENTE',
                    style: TextStyle(fontSize: 19),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
