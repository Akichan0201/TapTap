import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import '../game/tap_tap_game.dart';
import '../game/config.dart';

class GhostBird extends SpriteComponent with HasGameRef<TapTapGame> {
  final String id;
  int remoteScore = 0;

  GhostBird({required this.id}) : super(size: Vector2(GameConfig.birdWidth, GameConfig.birdHeight), anchor: Anchor.center);

  @override
  Future<void> onLoad() async {
    sprite = await gameRef.loadSprite('bird.png');
    // Tint ghost bird to distinguish from local player
    paint.colorFilter = ColorFilter.mode(Colors.blue.withOpacity(0.5), BlendMode.srcIn);
    
    // Set initial position out of view or at center
    position = Vector2(gameRef.size.x / 2, gameRef.size.y / 2);

    // Add player tag
    add(TextComponent(
      text: 'Player ${id.substring(0, 4)}',
      textRenderer: TextPaint(
        style: const TextStyle(fontSize: 10, color: Colors.white, backgroundColor: Colors.black26),
      ),
      anchor: Anchor.bottomCenter,
      position: Vector2(size.x / 2, -5),
    ));
  }

  void updateData(double y, int score) {
    position.y = y;
    remoteScore = score;
  }
}
