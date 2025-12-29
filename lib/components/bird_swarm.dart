import 'dart:math';
import 'package:flame/components.dart';
import '../game/config.dart';

class BirdSwarmComponent extends PositionComponent with HasGameRef {
  final int birdCount = 15;
  final Random _random = Random();

  @override
  Future<void> onLoad() async {
    for (int i = 0; i < birdCount; i++) {
        add(_SwarmBird(
          sprite: await gameRef.loadSprite('bird.png'),
          startPos: Vector2(
            -50 - _random.nextDouble() * 200, 
            _random.nextDouble() * (gameRef.size.y - GameConfig.groundHeight)
          ),
          speed: 400 + _random.nextDouble() * 200,
        ));
    }
    
    // Self-remove after some time
    Future.delayed(const Duration(seconds: 5), () {
      removeFromParent();
    });
  }
}

class _SwarmBird extends SpriteComponent {
  final double speed;
  _SwarmBird({required Sprite sprite, required Vector2 startPos, required this.speed}) 
    : super(sprite: sprite, position: startPos, size: Vector2(30, 24), anchor: Anchor.center);

  @override
  void update(double dt) {
    super.update(dt);
    position.x += speed * dt;
    // Periodic wobble
    position.y += sin(position.x / 20) * 2;
  }
}
