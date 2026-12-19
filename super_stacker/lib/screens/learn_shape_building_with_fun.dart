import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

import 'different_levels_of_difficulties_to_play_with.dart';

class LearnShapeBuildingWithFun extends StatefulWidget {
  const LearnShapeBuildingWithFun({super.key});

  @override
  State<LearnShapeBuildingWithFun> createState() =>
      _LearnShapeBuildingWithFunState();
}

class _LearnShapeBuildingWithFunState
    extends State<LearnShapeBuildingWithFun> {
  final FlutterTts tts = FlutterTts();

  final List<Map<String, String>> shapes = [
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

  Future<void> speak(String name) async {
    await tts.setLanguage('pt-BR');
    await tts.setSpeechRate(0.45);
    await tts.speak(name);
  }

  @override
  void dispose() {
    tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Aprenda as Formas'),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Text(
              'Aprenda construindo!',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: GridView.builder(
                itemCount: shapes.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                ),
                itemBuilder: (context, index) {
                  final shape = shapes[index];

                  return GestureDetector(
                    onTap: () => speak(shape['name']!),
                    child: Card(
                      color: Colors.orange.shade50,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.all(10),
                              child: Image.asset(
                                'assets/shapes_faces_emotions/'
                                '${shape['image']}',
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                          Text(
                            shape['name']!,
                            style: const TextStyle(
                              fontSize: 21,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const DifferentLevelsOfDifficultiesToPlayWith(),
                  ),
                );
              },
              child: const Text('ESCOLHER DIFICULDADE'),
            ),
          ],
        ),
      ),
    );
  }
}
