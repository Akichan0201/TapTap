import 'package:flutter/material.dart';
import '../game/tap_tap_game.dart';

class MainMenu extends StatelessWidget {
  final TapTapGame game;
  const MainMenu({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black.withOpacity(0.5),
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'TAPTAP!',
              style: TextStyle(fontSize: 60, color: Colors.orange, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: game.startGame,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
              ),
              child: const Text('START GAME', style: TextStyle(color: Colors.black, fontSize: 24)),
            ),
          ],
        ),
      ),
    );
  }
}
