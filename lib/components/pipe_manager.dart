import 'dart:math';
import 'package:flame/components.dart';
import '../game/tap_tap_game.dart';
import '../game/config.dart';
import 'pipe.dart';

class PipeManager extends TimerComponent with HasGameRef<TapTapGame> {
  final Random _random = Random();

  PipeManager() : super(period: GameConfig.pipeInterval, repeat: true);

  @override
  void onTick() {
    if (gameRef.state == GameState.playing) {
      spawnPipe();
      // Randomize the next interval between 1.0 and 1.8 seconds for unpredictable patterns
      timer.limit = GameConfig.pipeInterval + (_random.nextDouble() - 0.5) * 0.8;
    }
  }

  void spawnPipe() {
    final padding = 50.0;
    final minGapY = GameConfig.gapSize / 2 + padding;
    final maxGapY = gameRef.size.y - GameConfig.groundHeight - GameConfig.gapSize / 2 - padding;
    final gapY = minGapY + _random.nextDouble() * (maxGapY - minGapY);

    gameRef.add(PipePairComponent(x: gameRef.size.x, gapY: gapY));
  }

  void reset() {
    timer.limit = GameConfig.pipeInterval;
    timer.reset();
  }
}
