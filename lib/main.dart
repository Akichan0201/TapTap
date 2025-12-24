import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'game/tap_tap_game.dart';
import 'ui/hud.dart';
import 'ui/main_menu.dart';
import 'ui/game_over.dart';

void main() {
  runApp(const TapTapApp());
}

class TapTapApp extends StatelessWidget {
  const TapTapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TapTap!',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.pressStart2pTextTheme(),
      ),
      home: Scaffold(
        body: GameWidget(
          game: TapTapGame(),
          overlayBuilderMap: {
            'MainMenu': (context, TapTapGame game) => MainMenu(game: game),
            'HUD': (context, TapTapGame game) => HUD(game: game),
            'GameOver': (context, TapTapGame game) => GameOver(game: game),
          },
          initialActiveOverlays: const ['MainMenu'],
        ),
      ),
    );
  }
}
