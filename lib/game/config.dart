import 'package:flutter/material.dart';
import 'dart:ui';

class GameConfig {
  // Navigation Physics (Low-G Fluid Feel)
  static const double gravity = 450.0;
  static const double liftForce = -220.0;
  static const double glideGravity = 150.0;
  static const double linearDamping = 0.6;
  static const double horizontalSpeed = 180.0;
  
  // World Layout
  static const double gliderWidth = 48.0;
  static const double gliderHeight = 32.0;
  static const double monolithWidth = 60.0;
  static const double groundHeight = 80.0;
  static const double gapSize = 180.0;
  
  // Narrative
  static const double levelDurationSeconds = 60.0;
  static const double safeZoneDuration = 10.0;
}

class AppPalette {
  static const List<String> narrativeFragments = [
    "The silence is heavy here...",
    "Memories flicker like fading embers.",
    "A journey without an end, or a beginning?",
    "The monoliths stand as silent witnesses.",
    "Echoes of a life once lived.",
    "Weightless, yet carried by the past.",
    "The air tastes of ozone and regret.",
    "A horizon that never draws closer.",
    "In the stillness, I find myself.",
    "The journey is the destination."
  ];
  static const List<Color> levelColors = [
    Color(0xFFE0F2F1), // Level 1: Pale Teal
    Color(0xFFF3E5F5), // Level 2: Soft Lavender
    Color(0xFFFFF3E0), // Level 3: Misty Orange
    Color(0xFFE8EAF6), // Level 4: Deep Sky
    Color(0xFFF1F8E9), // Level 5: Pastel Mint
    Color(0xFFECEFF1), // Level 6: Steel Grey
    Color(0xFFFAFAFA), // Level 7: Bone White
    Color(0xFFF5F5F5), // Level 8: Smoke
    Color(0xFF37474F), // Level 9: Dark Blue Grey
    Color(0xFF212121), // Level 10: Liminal Black
  ];
  
  static const Color textLight = Color(0xFFF0F3F4);
  static const Color textDark = Color(0xFFFDFEFE);
  
  static const Color primary = Color(0xFF3498DB);
  static const Color secondary = Color(0xFF2ECC71);
  static const Color accent = Color(0xFFE74C3C);
  static const Color glassBase = Color(0x33FFFFFF);
  static const Color glassBorder = Color(0x4DFFFFFF);
}

class GamingStyles {
  static BoxDecoration glass({double opacity = 0.1, double blur = 10.0}) {
    return BoxDecoration(
      color: Colors.white.withValues(alpha: opacity),
      borderRadius: BorderRadius.circular(16),
      border: Border.all(color: Colors.white.withValues(alpha: 0.2)),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withValues(alpha: 0.1),
          blurRadius: 10,
          spreadRadius: 2,
        ),
      ],
    );
  }
}
