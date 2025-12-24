import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame_audio/flame_audio.dart';
import '../game/tap_tap_game.dart';
import '../game/config.dart';

class BirdComponent extends SpriteComponent with HasGameRef<TapTapGame>, CollisionCallbacks {
  double velocityY = 0;

  BirdComponent() : super(size: Vector2(GameConfig.birdWidth, GameConfig.birdHeight), anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    sprite = await gameRef.loadSprite('bird.png');
    add(CircleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);
    if (gameRef.state == GameState.playing) {
      velocityY += GameConfig.gravity * dt;
      position.y += velocityY * dt;

      // Rotate bird based on velocity
      angle = (velocityY / 500).clamp(-0.5, 0.5);
    }
  }

  void flap() {
    velocityY = GameConfig.jumpForce;
    FlameAudio.play('flap.wav');
  }

  @override
  void onCollisionStart(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollisionStart(intersectionPoints, other);
    FlameAudio.play('hit.wav');
    gameRef.gameOver();
  }
}
