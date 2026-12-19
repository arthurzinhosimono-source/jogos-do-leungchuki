import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

import 'learn_shape_building_with_fun.dart';

class TimeManagementSkillsImproved extends StatefulWidget {
  const TimeManagementSkillsImproved({super.key});

  @override
  State<TimeManagementSkillsImproved> createState() =>
      _TimeManagementSkillsImprovedState();
}

class _TimeManagementSkillsImprovedState
    extends State<TimeManagementSkillsImproved> {
  final FlutterTts tts = FlutterTts();

  Future<void> speakInstructions() async {
    await tts.setLanguage('pt-BR');
    await tts.setSpeechRate(0.45);
    await tts.speak(
      'Vamos aprender a administrar o tempo! '
      'Empilhe as formas antes que o relógio termine.',
    );
  }

  @override
  void initState() {
    super.initState();
    speakInstructions();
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
        title: const Text('Gerenciamento do Tempo'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.access_time_filled,
              size: 110,
              color: Colors.orange,
            ),

            const SizedBox(height: 25),

            const Text(
              'Vamos brincar e aprender!',
              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 20),

            const Text(
              'Você precisa organizar as formas e '
              'construir uma torre antes que o tempo termine.',
              style: TextStyle(fontSize: 19),
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 35),

            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        const LearnShapeBuildingWithFun(),
                  ),
                );
              },
              child: const Text('CONTINUAR'),
            ),

            TextButton.icon(
              onPressed: speakInstructions,
              icon: const Icon(Icons.volume_up),
              label: const Text('Ouvir instruções'),
            ),
          ],
        ),
      ),
    );
  }
}
