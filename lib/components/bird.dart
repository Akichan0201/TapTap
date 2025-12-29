import 'package:flame/collisions.dart';
import 'package:flame/components.dart';
import 'package:flame_audio/flame_audio.dart';
import '../game/tap_tap_game.dart';
import '../game/config.dart';
import 'pipe.dart';

class BirdComponent extends SpriteComponent with HasGameRef<TapTapGame>, CollisionCallbacks {
  double velocityY = 0;
  bool isGliding = false;
  bool autoPilot = false;

  BirdComponent() : super(size: Vector2(GameConfig.gliderWidth, GameConfig.gliderHeight), anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    sprite = await gameRef.loadSprite('bird.png');
    add(CircleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);
    
    if (autoPilot) {
      // Gentle floating in Safe Zone
      position.y += (gameRef.size.y / 2 - position.y) * dt;
      angle = 0;
      return;
    }

    if (gameRef.state == GameState.playing) {
      double currentGravity = isGliding ? GameConfig.glideGravity : GameConfig.gravity;
      
      velocityY += currentGravity * dt;
      // Apply damping
      velocityY *= (1.0 - GameConfig.linearDamping * dt);
      
      position.y += velocityY * dt;

      // Rotate glider based on velocity
      angle = (velocityY / 400).clamp(-0.4, 0.4);

      // Keep within bounds
      if (position.y < 0) {
        position.y = 0;
        velocityY = 0;
      }
      if (position.y > gameRef.size.y - GameConfig.groundHeight) {
        if (gameRef.state == GameState.playing) {
           gameRef.gameOver();
        }
      }
    }
  }

  void flap() {
    if (autoPilot) return;
    velocityY = GameConfig.liftForce;
    isGliding = true;
    if (gameRef.isSoundEnabled) {
      FlameAudio.play('flap.wav');
    }
  }

  void stopGlide() {
    isGliding = false;
  }

  void startAutoPilot() {
    autoPilot = true;
    velocityY = 0;
  }

  void stopAutoPilot() {
    autoPilot = false;
  }

  @override
  void onCollisionStart(Set<Vector2> intersectionPoints, PositionComponent other) {
    super.onCollisionStart(intersectionPoints, other);
    if (!autoPilot && gameRef.state == GameState.playing) {
      if (gameRef.isSoundEnabled) {
        FlameAudio.play('hit.wav');
        Future.delayed(const Duration(milliseconds: 200), () {
           FlameAudio.play('die.wav');
        });
      }
      // Snap position back slightly if hitting a monolith to prevent clipping through
      if (other is PipeComponent) {
        position.x -= 5; 
      }
      gameRef.gameOver();
    }
  }
}
