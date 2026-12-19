import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

import 'home_screen.dart';

class WellDoneScreen extends StatefulWidget {
  final int score;
  final String difficulty;

  const WellDoneScreen({
    super.key,
    required this.score,
    required this.difficulty,
  });

  @override
  State<WellDoneScreen> createState() => _WellDoneScreenState();
}

class _WellDoneScreenState extends State<WellDoneScreen> {
  final FlutterTts tts = FlutterTts();

  @override
  void initState() {
    super.initState();
    congratulate();
  }

  Future<void> congratulate() async {
    await tts.setLanguage('pt-BR');
    await tts.setSpeechRate(0.45);

    await tts.speak(
      'Muito bem! Parabéns! '
      'Você empilhou ${widget.score} formas!',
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
      backgroundColor: Colors.amber.shade100,

      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                const Icon(
                  Icons.emoji_events,
                  size: 120,
                  color: Colors.orange,
                ),

                const SizedBox(height: 20),

                const Text(
                  'WELL DONE!',
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                ),

                const SizedBox(height: 15),

                const Text(
                  'Muito bem! Você conseguiu!',
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 25),

                Text(
                  'Pontuação: ${widget.score}',
                  style: const TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                Text(
                  'Dificuldade: ${widget.difficulty}',
                  style: const TextStyle(
                    fontSize: 20,
                  ),
                ),

                const SizedBox(height: 35),

                Image.asset(
                  'assets/shapes_faces_emotions/star_happy.png',
                  width: 100,
                  height: 100,
                ),

                const SizedBox(height: 30),

                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const HomeScreen(),
                      ),
                      (route) => false,
                    );
                  },

                  icon: const Icon(Icons.home),
                  label: const Text('VOLTAR AO INÍCIO'),

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 25,
                      vertical: 17,
                    ),
                  ),
                ),

                TextButton.icon(
                  onPressed: congratulate,
                  icon: const Icon(Icons.volume_up),
                  label: const Text('Ouvir parabéns'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
