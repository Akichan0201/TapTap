import 'package:flutter/material.dart';
import '../game/tap_tap_game.dart';
import '../game/config.dart';

class GameOverMenu extends StatelessWidget {
  final TapTapGame game;
  const GameOverMenu({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.black.withValues(alpha: 0.5),
      child: GestureDetector(
        onTap: game.resetLevel,
        behavior: HitTestBehavior.opaque,
        child: Stack(
          children: [
            // Center content
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Image.asset('assets/images/game-over.png', width: 220),
                  const SizedBox(height: 40),
                  Image.asset('assets/images/bird.png', width: 60, height: 45),
                  const SizedBox(height: 40),
                  const Text(
                    'RESTART',
                    style: TextStyle(
                      fontSize: 32,
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 4,
                      shadows: [
                        Shadow(color: Colors.black45, blurRadius: 4, offset: Offset(0, 2)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'TAP ANYWHERE TO CONTINUE',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.white.withValues(alpha: 0.7),
                      fontWeight: FontWeight.w400,
                      letterSpacing: 2,
                    ),
                  ),
                ],
              ),
            ),
            // Back button top left - placed after Center content so it's on top
            Positioned(
              top: 60,
              left: 40,
              child: GestureDetector(
                onTap: () {
                  game.overlays.remove('GameOver');
                  game.exitToMenu();
                },
                child: const Text(
                  'BACK',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    letterSpacing: 4,
                    fontWeight: FontWeight.w900,
                    shadows: [
                      Shadow(color: Colors.black45, blurRadius: 4, offset: Offset(0, 2)),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
