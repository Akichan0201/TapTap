import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flame_audio/flame_audio.dart';
import 'package:flutter/material.dart';
import '../components/bird.dart';
import '../components/background.dart';
import '../components/ground.dart';
import '../components/pipe.dart';
import '../components/pipe_manager.dart';
import 'config.dart';
import 'game_persistence.dart';
import '../components/bird_swarm.dart';

enum GameState { init, idle, playing, gameOver, transitioning }

class TapTapGame extends FlameGame with TapCallbacks, HasCollisionDetection, ChangeNotifier {
  late BirdComponent bird;
  late PipeManager pipeManager;
  GameState state = GameState.init;
  
  final Map<int, int> levelGoals = {
    1: 20,
    2: 30,
    3: 40,
    4: 60,
    5: 80,
  };

  int currentLevel = 1;
  int score = 0;
  int pipesSpawned = 0;
  double levelProgress = 0.0; // 0.0 to 1.0

  bool isMusicEnabled = true;
  bool isSoundEnabled = true;
  int lastReachedLevel = 1;

  @override
  Future<void> onLoad() async {
    // Preload basic assets
    await images.loadAll(['bird.png', 'background.png', 'pipe.png', 'ground.png']);
    await FlameAudio.audioCache.loadAll([
      'flap.wav', 
      'hit.wav', 
      'score.wav', 
      'die.wav', 
      'swoosh.wav'
    ]);

    add(BackgroundComponent());
    add(pipeManager = PipeManager());
    add(bird = BirdComponent());
    add(GroundComponent());

    // Load settings
    isMusicEnabled = await GamePersistence.isMusicEnabled();
    isSoundEnabled = await GamePersistence.isSoundEnabled();
    lastReachedLevel = await GamePersistence.getLastReachedLevel();

    state = GameState.idle;
    overlays.add('MainMenu');
  }

  @override
  void onTapDown(TapDownEvent event) {
    switch (state) {
      case GameState.playing:
        bird.flap();
        break;
      case GameState.gameOver:
        resetLevel();
        break;
      default:
        break;
    }
  }

  @override
  void onTapUp(TapUpEvent event) {
    if (state == GameState.playing) {
      bird.stopGlide();
    }
  }

  void startGame() {
    state = GameState.playing;
    notifyListeners();
    score = 0;
    levelProgress = 0;
    
    bird.position = Vector2(size.x * 0.2, size.y / 2);
    bird.velocityY = 0;
    
    pipeManager.reset();
    
    overlays.remove('MainMenu');
    overlays.add('HUD');
    resumeEngine();
  }

  void startAtLevel(int level) {
    currentLevel = level;
    startGame();
  }

  void toggleMusic(bool enabled) {
    isMusicEnabled = enabled;
    GamePersistence.setMusicEnabled(enabled);
    notifyListeners();
  }

  void toggleSound(bool enabled) {
    isSoundEnabled = enabled;
    GamePersistence.setSoundEnabled(enabled);
    notifyListeners();
  }

  void gameOver() {
    state = GameState.gameOver;
    overlays.remove('HUD');
    overlays.add('GameOver'); 
    pauseEngine();
    notifyListeners();
  }

  void resetLevel() {
    state = GameState.playing;
    notifyListeners();
    score = 0;
    pipesSpawned = 0;
    levelProgress = 0;
    bird.position = Vector2(size.x * 0.2, size.y / 2);
    bird.velocityY = 0;
    bird.angle = 0;
    
    pipeManager.reset();
    
    resumeEngine();
    overlays.remove('GameOver');
    overlays.add('HUD');
  }

  @override
  void update(double dt) {
    super.update(dt);
  }

  void exitToMenu() {
    // Save current level progress
    GamePersistence.setLastReachedLevel(currentLevel);
    lastReachedLevel = currentLevel;
    
    // Stop game and go back to menu
    pauseEngine();
    overlays.remove('HUD');
    overlays.remove('GameOver');
    overlays.remove('LevelClear');
    overlays.add('MainMenu');
    notifyListeners();
  }

  void nextLevel() {
    if (currentLevel < 10) {
      currentLevel++;
      state = GameState.transitioning;
      overlays.remove('HUD');
      overlays.add('LevelClear');
      
      GamePersistence.setLastReachedLevel(currentLevel);
      lastReachedLevel = currentLevel;
      
      Future.delayed(const Duration(seconds: 2), () {
        overlays.remove('LevelClear');
        resetLevel();
      });
    } else {
      overlays.add('Credits');
    }
  }

  void incrementScore() {
    if (state != GameState.playing) return;
    score++;
    
    final goal = levelGoals[currentLevel] ?? (80 + (currentLevel - 5) * 20);
    levelProgress = (score / goal).clamp(0, 1);

    if (isSoundEnabled) {
      FlameAudio.play('score.wav');
    }

    if (score % 10 == 0) {
      _triggerSwarm();
    }

    if (score >= goal) {
      nextLevel();
    }
    
    notifyListeners();
  }

  void _triggerSwarm() {
    add(BirdSwarmComponent());
  }
}
