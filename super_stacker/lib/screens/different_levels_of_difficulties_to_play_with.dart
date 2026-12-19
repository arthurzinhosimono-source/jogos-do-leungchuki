import 'dart:async';

import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter_tts/flutter_tts.dart';

import 'well_done_screen.dart';

class DifferentLevelsOfDifficultiesToPlayWith
    extends StatefulWidget {
  const DifferentLevelsOfDifficultiesToPlayWith({super.key});

  @override
  State<DifferentLevelsOfDifficultiesToPlayWith> createState() =>
      _DifferentLevelsOfDifficultiesToPlayWithState();
}

class _DifferentLevelsOfDifficultiesToPlayWithState
    extends State<DifferentLevelsOfDifficultiesToPlayWith> {

  final AudioPlayer effectsPlayer = AudioPlayer();
  final FlutterTts tts = FlutterTts();

  Timer? gameTimer;

  String difficulty = 'Fácil';

  int timeLeft = 60;
  int score = 0;
  int target = 5;

  bool started = false;
  bool finished = false;

  final List<Map<String, dynamic>> shapeOptions = [
    {
      'name': 'Círculo',
      'image': 'circle_happy.png',
    },
    {
      'name': 'Quadrado',
      'image': 'square_happy.png',
    },
    {
      'name': 'Triângulo',
      'image': 'triangle_happy.png',
    },
    {
      'name': 'Estrela',
      'image': 'star_happy.png',
    },
  ];

  final List<Map<String, dynamic>> stackedShapes = [];

  void selectDifficulty(String level) {
    setState(() {
      difficulty = level;

      switch (level) {
        case 'Fácil':
          timeLeft = 60;
          target = 5;
          break;

        case 'Médio':
          timeLeft = 45;
          target = 8;
          break;

        case 'Difícil':
          timeLeft = 30;
          target = 10;
          break;
      }
    });
  }

  Future<void> startGame() async {
    if (started) return;

    setState(() {
      started = true;
      finished = false;
      score = 0;
      stackedShapes.clear();
    });

    await tts.setLanguage('pt-BR');
    await tts.speak('Vamos empilhar as formas! Comece agora!');

    gameTimer = Timer.periodic(
      const Duration(seconds: 1),
      (timer) {
        if (!mounted || finished) {
          timer.cancel();
          return;
        }

        if (timeLeft <= 1) {
          setState(() {
            timeLeft = 0;
          });
          finishGame();
        } else {
          setState(() {
            timeLeft--;
          });
        }
      },
    );
  }

  Future<void> stackShape(int index) async {
    if (!started || finished) return;

    final shape = shapeOptions[index];

    final sizes = ['small', 'medium', 'large'];
    final selectedSize = sizes[score % sizes.length];

    setState(() {
      stackedShapes.add({
        'name': shape['name'],
        'image': shape['image'],
        'size': selectedSize,
      });

      score++;
    });

    await effectsPlayer.play(
      AssetSource('sound_effects/stack.mp3'),
    );

    if (score >= target) {
      finishGame();
    }
  }

  Future<void> finishGame() async {
    if (finished) return;

    finished = true;
    gameTimer?.cancel();

    await effectsPlayer.stop();
    await effectsPlayer.play(
      AssetSource('sound_effects/success.mp3'),
    );

    await tts.speak(
      'Muito bem! Você conseguiu empilhar as formas!',
    );

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => WellDoneScreen(
          score: score,
          difficulty: difficulty,
        ),
      ),
    );
  }

  @override
  void dispose() {
    gameTimer?.cancel();
    effectsPlayer.dispose();
    tts.stop();
    super.dispose();
  }

  Widget difficultyButton(String level) {
    final selected = difficulty == level;

    return ElevatedButton(
      onPressed: () => selectDifficulty(level),
      style: ElevatedButton.styleFrom(
        backgroundColor:
            selected ? Colors.deepPurple : Colors.grey.shade300,
        foregroundColor:
            selected ? Colors.white : Colors.black,
      ),
      child: Text(level),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Empilhador de Formas'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/backgrounds/game_bg.png'),
            fit: BoxFit.cover,
          ),
        ),

        child: SafeArea(
          child: Column(
            children: [

              const SizedBox(height: 12),

              const Text(
                'Escolha sua dificuldade!',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),

              Wrap(
                spacing: 8,
                children: [
                  difficultyButton('Fácil'),
                  difficultyButton('Médio'),
                  difficultyButton('Difícil'),
                ],
              ),

              const SizedBox(height: 12),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    'Tempo: $timeLeft s',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  Text(
                    'Pontos: $score / $target',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              if (!started)
                ElevatedButton(
                  onPressed: startGame,
                  child: const Text('COMEÇAR JOGO'),
                ),

              Expanded(
                child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.all(16),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.75),
                    borderRadius: BorderRadius.circular(20),
                  ),

                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [

                      const Text(
                        'Sua torre de formas',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const Spacer(),

                      ...stackedShapes.map((shape) {
                        double size;

                        switch (shape['size']) {
                          case 'small':
                            size = 45;
                            break;
                          case 'medium':
                            size = 65;
                            break;
                          default:
                            size = 85;
                        }

                        return Image.asset(
                          'assets/shapes_faces_emotions/'
                          '${shape['image']}',
                          width: size,
                          height: size,
                        );
                      }),

                      const Spacer(),
                    ],
                  ),
                ),
              ),

              const Text(
                'Toque nas formas para empilhar!',
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              Wrap(
                alignment: WrapAlignment.center,
                spacing: 12,
                children: List.generate(
                  shapeOptions.length,
                  (index) {
                    return GestureDetector(
                      onTap: () => stackShape(index),
                      child: Image.asset(
                        'assets/shapes_faces_emotions/'
                        '${shapeOptions[index]['image']}',
                        width: 65,
                        height: 65,
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 15),
            ],
          ),
        ),
      ),
    );
  }
}
