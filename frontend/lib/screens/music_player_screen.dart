/*
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/game_provider.dart';

class MusicPlayerScreen extends StatelessWidget {
  const MusicPlayerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('🎵 음악 플레이어'),
        backgroundColor: Colors.purple,
      ),
      body: Consumer<GameProvider>(
        child: const Column(
          children: [
            SizedBox(height: 20),
            GameCharacter(),
            SizedBox(height: 20),
            GameBackground(),
            SizedBox(height: 20),
            ParticleEffect(),
          ],
        ),

        builder: (context, gameProvider, child) {
          print('builder 실행됨 점수: ${gameProvider.score}');

          return Column(
            children: [
              Container(
                padding: const EdgeInsets.all(20),
                margin: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.amber,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Text(
                  '점수: ${gameProvider.score}',
                  style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              child!,

              ElevatedButton(
                onPressed: () {
                  gameProvider.addScore();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 15,
                  ),
                ),
                child: const Text(
                  '점수 올리기 +10',
                  style: TextStyle(fontSize: 20),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}*/
