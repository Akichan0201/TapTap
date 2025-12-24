import 'package:flame/components.dart';
import 'package:flame/parallax.dart';
import 'package:flutter/painting.dart';
import '../game/tap_tap_game.dart';
import '../game/config.dart';

class BackgroundComponent extends ParallaxComponent<TapTapGame> with HasGameRef<TapTapGame> {
  @override
  Future<void> onLoad() async {
    parallax = await gameRef.loadParallax(
      [ParallaxImageData('background.png')],
      baseVelocity: Vector2(GameConfig.pipeSpeed / 4, 0),
    );
  }
}
