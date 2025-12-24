import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame_audio/flame_audio.dart';
import 'package:flutter/material.dart';
import '../game/tap_tap_game.dart';
import '../game/config.dart';

class PipeComponent extends SpriteComponent with HasGameRef<TapTapGame> {
  final bool isTop;

  PipeComponent({required this.isTop, required Vector2 position, required Vector2 size})
      : super(position: position, size: size, anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    sprite = await gameRef.loadSprite('pipe.png');
    add(RectangleHitbox());
    if (isTop) {
      flipVertically();
    }
  }

  @override
  void update(double dt) {
    super.update(dt);
  }
}

class PipePairComponent extends PositionComponent with HasGameRef<TapTapGame> {
  final double gapY;
  bool scored = false;

  PipePairComponent({required double x, required this.gapY}) : super(position: Vector2(x, 0));

  @override
  Future<void> onLoad() async {
    final topPipeHeight = gapY - GameConfig.gapSize / 2;
    final bottomPipeHeight = gameRef.size.y - (gapY + GameConfig.gapSize / 2) - GameConfig.groundHeight;

    // Top Pipe
    add(PipeComponent(
      isTop: true,
      position: Vector2(GameConfig.pipeWidth / 2, topPipeHeight / 2),
      size: Vector2(GameConfig.pipeWidth, topPipeHeight),
    ));

    // Bottom Pipe
    add(PipeComponent(
      isTop: false,
      position: Vector2(GameConfig.pipeWidth / 2, gapY + GameConfig.gapSize / 2 + bottomPipeHeight / 2),
      size: Vector2(GameConfig.pipeWidth, bottomPipeHeight),
    ));
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (gameRef.state == GameState.playing) {
      position.x -= GameConfig.pipeSpeed * dt;

      if (!scored && position.x + GameConfig.pipeWidth < gameRef.bird.position.x) {
        scored = true;
        gameRef.incrementScore();
        FlameAudio.play('score.wav');
      }
    }
    if (position.x + GameConfig.pipeWidth < 0) {
      removeFromParent();
    }
  }
}
