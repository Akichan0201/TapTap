import 'package:flutter/material.dart';
import '../game/tap_tap_game.dart';

class HUD extends StatelessWidget {
  final TapTapGame game;
  const HUD({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 50,
      left: 0,
      right: 0,
      child: Center(
        child: Text(
          '${game.score}',
          style: const TextStyle(
            fontSize: 48,
            color: Colors.white,
            fontWeight: FontWeight.bold,
            shadows: [Shadow(blurRadius: 10, color: Colors.black)],
          ),
        ),
      ),
    );
  }
}
