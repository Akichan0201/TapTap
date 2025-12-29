import 'package:shared_preferences/shared_preferences.dart';

class GamePersistence {
  static const String _musicKey = 'music_enabled';
  static const String _soundKey = 'sound_enabled';
  static const String _lastLevelKey = 'last_reached_level';
  static const String _highScoreKey = 'high_score';

  static Future<bool> isMusicEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_musicKey) ?? true;
  }

  static Future<void> setMusicEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_musicKey, enabled);
  }

  static Future<bool> isSoundEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_soundKey) ?? true;
  }

  static Future<void> setSoundEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_soundKey, enabled);
  }

  static Future<int> getLastReachedLevel() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_lastLevelKey) ?? 1;
  }

  static Future<void> setLastReachedLevel(int level) async {
    final prefs = await SharedPreferences.getInstance();
    final current = prefs.getInt(_lastLevelKey) ?? 1;
    if (level > current) {
      await prefs.setInt(_lastLevelKey, level);
    }
  }

  static Future<int> getHighScore() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_highScoreKey) ?? 0;
  }

  static Future<void> saveHighScore(int score) async {
    final prefs = await SharedPreferences.getInstance();
    final currentHigh = prefs.getInt(_highScoreKey) ?? 0;
    if (score > currentHigh) {
      await prefs.setInt(_highScoreKey, score);
    }
  }
}
