import 'dart:math';
import 'package:flame/components.dart';
import '../game/tap_tap_game.dart';
import '../game/config.dart';
import 'pipe.dart';

class PipeManager extends TimerComponent with HasGameRef<TapTapGame> {
  final Random _random = Random();

  PipeManager() : super(period: 2.0, repeat: true); // Meditative 2s interval

  @override
  void onTick() {
    if (gameRef.state == GameState.playing) {
      final goal = gameRef.levelGoals[gameRef.currentLevel] ?? (80 + (gameRef.currentLevel - 5) * 20);
      if (gameRef.pipesSpawned < goal) {
        spawnPipe();
      }
    }
  }

  void spawnPipe() {
    final padding = 60.0;
    final minGapY = GameConfig.gapSize / 2 + padding;
    final maxGapY = gameRef.size.y - GameConfig.groundHeight - GameConfig.gapSize / 2 - padding;
    final gapY = minGapY + _random.nextDouble() * (maxGapY - minGapY);

    gameRef.pipesSpawned++;
    gameRef.add(PipePairComponent(x: gameRef.size.x, gapY: gapY));
  }

  void reset() {
    timer.reset();
    clearPipes();
  }

  void clearPipes() {
    gameRef.children.whereType<PipePairComponent>().toList().forEach((pipe) => pipe.removeFromParent());
  }
}
