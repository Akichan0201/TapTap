import 'package:flutter/material.dart';
import '../game/tap_tap_game.dart';
import '../game/score_service.dart';

class GameOver extends StatelessWidget {
  final TapTapGame game;
  const GameOver({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<int>(
      future: ScoreService.getHighScore(),
      builder: (context, snapshot) {
        final highScore = snapshot.data ?? 0;
        return Container(
          color: Colors.black.withOpacity(0.8),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'GAME OVER',
                  style: TextStyle(fontSize: 48, color: Colors.red, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 20),
                Text(
                  'SCORE: ${game.score}',
                  style: const TextStyle(fontSize: 32, color: Colors.white),
                ),
                Text(
                  'HIGH SCORE: $highScore',
                  style: const TextStyle(fontSize: 24, color: Colors.yellow),
                ),
                const SizedBox(height: 40),
                ElevatedButton(
                  onPressed: game.resetGame,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
                  ),
                  child: const Text('RETRY', style: TextStyle(color: Colors.black, fontSize: 24)),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
