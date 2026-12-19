import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'prepare_screen.dart';

class DialogueChefsScreen extends StatefulWidget {
  const DialogueChefsScreen({super.key});

  @override
  State<DialogueChefsScreen> createState() =>
      _DialogueChefsScreenState();
}

class _DialogueChefsScreenState
    extends State<DialogueChefsScreen> {
  final FlutterTts tts = FlutterTts();

  int dialogue = 0;

  final List<String> dialogues = [
    'Olá! Eu sou Arthur!',
    'Oi! Eu sou Mikaelly!',
    'Hoje vamos aprender a preparar frango frito!',
    'Vamos começar escolhendo os ingredientes!',
  ];

  @override
  void initState() {
    super.initState();
    configureTts();
    speakDialogue();
  }

  Future<void> configureTts() async {
    await tts.setLanguage('pt-BR');
    await tts.setSpeechRate(0.45);
    await tts.setPitch(1.1);
  }

  Future<void> speakDialogue() async {
    await tts.stop();
    await tts.speak(dialogues[dialogue]);
  }

  void nextDialogue() {
    if (dialogue < dialogues.length - 1) {
      setState(() {
        dialogue++;
      });
      speakDialogue();
    } else {
      tts.stop();

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const PrepareScreen(),
        ),
      );
    }
  }

  @override
  void dispose() {
    tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final bool isArthur = dialogue.isEven;

    return Scaffold(
      backgroundColor: Colors.orange.shade50,
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              isArthur
                  ? 'assets/chef_kids_arthur_and_mikaelly/arthur_happy.png'
                  : 'assets/chef_kids_arthur_and_mikaelly/mikaelly_happy.png',
              height: 270,
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  dialogues[dialogue],
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 25),
            ElevatedButton(
              onPressed: nextDialogue,
              child: const Text(
                'PRÓXIMO',
                style: TextStyle(fontSize: 20),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
