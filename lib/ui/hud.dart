import 'package:flutter/material.dart';
import '../game/tap_tap_game.dart';
import '../game/config.dart';

class HUD extends StatelessWidget {
  final TapTapGame game;
  const HUD({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: game,
      builder: (context, _) {
        return Stack(
          children: [
            // Back button top left
            Positioned(
              top: 60,
              left: 40,
              child: GestureDetector(
                onTap: game.exitToMenu,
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
            // Score Display top right
            Positioned(
              top: 60,
              right: 40,
              child: Text(
                'SCORE: ${game.score}',
                style: const TextStyle(
                  fontSize: 20,
                  color: Colors.white,
                  letterSpacing: 2,
                  fontWeight: FontWeight.w900,
                  shadows: [
                    Shadow(color: Colors.black45, blurRadius: 4, offset: Offset(0, 2)),
                  ],
                ),
              ),
            ),
            Positioned(
              bottom: 40,
              left: 40,
              right: 40,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'LEVEL ${game.currentLevel}',
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          letterSpacing: 4,
                          fontWeight: FontWeight.w900,
                          shadows: [
                            Shadow(color: Colors.black45, blurRadius: 4, offset: Offset(0, 2)),
                          ],
                        ),
                      ),
                      Text(
                        '${(game.levelProgress * 100).toInt()}%',
                        style: const TextStyle(
                          fontSize: 16,
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          shadows: [
                            Shadow(color: Colors.black45, blurRadius: 4, offset: Offset(0, 2)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(2),
                    child: LinearProgressIndicator(
                      value: game.levelProgress,
                      backgroundColor: Colors.black12,
                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                      minHeight: 2,
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
