import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame_audio/flame_audio.dart';
import 'package:flutter/material.dart';
import '../components/bird.dart';
import '../components/background.dart';
import '../components/ground.dart';
import '../components/pipe.dart';
import '../components/pipe_manager.dart';
import 'score_service.dart';

enum GameState { init, idle, playing, gameOver }

class TapTapGame extends FlameGame with TapCallbacks, HasCollisionDetection {
  late BirdComponent bird;
  late PipeManager pipeManager;
  GameState state = GameState.init;
  int score = 0;

  @override
  Future<void> onLoad() async {
    // Preload images and audio
    await images.loadAll(['bird.png', 'background.png', 'pipe.png', 'ground.png']);
    await FlameAudio.audioCache.loadAll(['flap.wav', 'hit.wav', 'score.wav']);

    add(BackgroundComponent());
    add(pipeManager = PipeManager());
    add(bird = BirdComponent());
    add(GroundComponent());

    state = GameState.idle;
  }

  @override
  void onTapDown(TapDownEvent event) {
    switch (state) {
      case GameState.idle:
        startGame();
        break;
      case GameState.playing:
        bird.flap();
        break;
      case GameState.gameOver:
        resetGame();
        break;
      default:
        break;
    }
  }

  void startGame() {
    state = GameState.playing;
    score = 0;
    bird.position = size / 2;
    bird.velocityY = 0;
    
    pipeManager.reset();
    pipeManager.spawnPipe();
    
    overlays.remove('MainMenu');
    overlays.add('HUD');
    resumeEngine();
  }

  void gameOver() {
    state = GameState.gameOver;
    ScoreService.saveHighScore(score);
    overlays.remove('HUD');
    overlays.add('GameOver');
    pauseEngine();
  }

  void resetGame() {
    state = GameState.idle;
    score = 0;
    bird.position = size / 2;
    bird.velocityY = 0;
    bird.angle = 0;
    
    // Remove all pipes
    children.whereType<PipePairComponent>().forEach((p) => p.removeFromParent());
    
    resumeEngine();
    overlays.remove('GameOver');
    overlays.add('MainMenu');
  }

  void incrementScore() {
    score++;
  }
}
