import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame/parallax.dart';
import 'package:flutter/widgets.dart';
import '../game/tap_tap_game.dart';
import '../game/config.dart';

class GroundComponent extends ParallaxComponent<TapTapGame> with HasGameRef<TapTapGame> {
  @override
  Future<void> onLoad() async {
    parallax = await gameRef.loadParallax(
      [ParallaxImageData('ground.png')],
      baseVelocity: Vector2(GameConfig.horizontalSpeed, 0),
      fill: LayerFill.none,
      alignment: Alignment.bottomCenter,
    );

    add(RectangleHitbox(
      position: Vector2(0, gameRef.size.y - GameConfig.groundHeight),
      size: Vector2(gameRef.size.x, GameConfig.groundHeight),
    ));
  }
}
