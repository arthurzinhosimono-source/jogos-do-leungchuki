import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';

import 'time_management_skills_improved.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AudioPlayer musicPlayer = AudioPlayer();

  @override
  void initState() {
    super.initState();
    playMusic();
  }

  Future<void> playMusic() async {
    await musicPlayer.setReleaseMode(ReleaseMode.loop);
    await musicPlayer.play(
      AssetSource('audio/splashing_around.mp3'),
    );
  }

  Future<void> startGame() async {
    await musicPlayer.stop();

    if (!mounted) return;

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const TimeManagementSkillsImproved(),
      ),
    );
  }

  @override
  void dispose() {
    musicPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('assets/backgrounds/home_bg.png'),
            fit: BoxFit.cover,
          ),
        ),
        child: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/logos_and_buttons/game_logo.png',
                width: 280,
                errorBuilder: (_, __, ___) =>
                    const Text(
                  'EMPILHADOR DE FORMAS',
                  style: TextStyle(
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 40),

              Image.asset(
                'assets/shapes_faces_emotions/circle_happy.png',
                width: 100,
                height: 100,
              ),

              const SizedBox(height: 40),

              ElevatedButton(
                onPressed: startGame,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 65,
                    vertical: 20,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text(
                  'PLAY!',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
