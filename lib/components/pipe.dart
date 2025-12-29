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
}

class PipePairComponent extends PositionComponent with HasGameRef<TapTapGame> {
  final double gapY;
  bool isPassed = false;

  PipePairComponent({required double x, required this.gapY}) : super(position: Vector2(x, 0));

  @override
  Future<void> onLoad() async {
    final topPipeHeight = gapY - GameConfig.gapSize / 2;
    final bottomPipeHeight = gameRef.size.y - (gapY + GameConfig.gapSize / 2) - GameConfig.groundHeight;

    add(PipeComponent(
      isTop: true,
      position: Vector2(GameConfig.monolithWidth / 2, topPipeHeight / 2),
      size: Vector2(GameConfig.monolithWidth, topPipeHeight),
    ));

    add(PipeComponent(
      isTop: false,
      position: Vector2(GameConfig.monolithWidth / 2, gapY + GameConfig.gapSize / 2 + bottomPipeHeight / 2),
      size: Vector2(GameConfig.monolithWidth, bottomPipeHeight),
    ));
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (gameRef.state == GameState.playing) {
      position.x -= GameConfig.horizontalSpeed * dt;
      
      // Scoring logic: when bird passes the right edge of the monolith
      // We use bird.x (center) > monolith right edge (position.x + width)
      if (!isPassed && gameRef.bird.position.x > position.x + GameConfig.monolithWidth) {
        isPassed = true;
        gameRef.incrementScore();
      }
    }
    if (position.x + GameConfig.monolithWidth < 0) {
      removeFromParent();
    }
  }
}
