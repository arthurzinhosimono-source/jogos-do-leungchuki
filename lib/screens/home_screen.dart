import 'package:flutter/material.dart';
import 'package:audioplayers/audioplayers.dart';
import 'dialogue_chefs_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final AudioPlayer player = AudioPlayer();

  @override
  void initState() {
    super.initState();
    playMusic();
  }

  Future<void> playMusic() async {
    await player.setReleaseMode(ReleaseMode.loop);
    await player.play(
      AssetSource('audio/splashing_around.mp3'),
    );
  }

  @override
  void dispose() {
    player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/backgrounds/kitchen_bg.png',
            fit: BoxFit.cover,
          ),
          Container(
            color: Colors.black.withValues(alpha: 0.15),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(
                'assets/logos_and_buttons/game_logo.png',
                height: 180,
              ),
              const SizedBox(height: 30),
              Image.asset(
                'assets/chef_kids_arthur_and_mikaelly/arthur.png',
                height: 150,
              ),
              const SizedBox(height: 25),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 55,
                    vertical: 18,
                  ),
                ),
                onPressed: () {
                  player.stop();

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const DialogueChefsScreen(),
                    ),
                  );
                },
                child: const Text(
                  'PLAY',
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
