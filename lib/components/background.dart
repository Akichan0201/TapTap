import 'package:flame/components.dart';
import 'package:flame/parallax.dart';
import 'package:flutter/painting.dart';
import '../game/tap_tap_game.dart';
import '../game/config.dart';

class BackgroundComponent extends ParallaxComponent<TapTapGame> with HasGameRef<TapTapGame> {
  late RectangleComponent colorOverlay;

  @override
  Future<void> onLoad() async {
    parallax = await gameRef.loadParallax(
      [ParallaxImageData('background.png')],
      baseVelocity: Vector2(GameConfig.horizontalSpeed / 6, 0),
    );

    colorOverlay = RectangleComponent(
      size: gameRef.size,
      paint: Paint()..color = AppPalette.levelColors[0].withOpacity(0.4),
    );
    add(colorOverlay);
  }

  @override
  void update(double dt) {
    super.update(dt);
    // Interpolate color based on current level
    final color = AppPalette.levelColors[(gameRef.currentLevel - 1) % AppPalette.levelColors.length];
    colorOverlay.paint.color = color.withOpacity(0.5);
  }
}
