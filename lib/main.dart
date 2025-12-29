import 'package:flame/flame.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'game/tap_tap_game.dart';
import 'ui/hud.dart';
import 'ui/main_menu.dart';
import 'ui/game_over_menu.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Flame.device.fullScreen();
  await Flame.device.setPortrait();
  runApp(const TapTapApp());
}

class TapTapApp extends StatelessWidget {
  const TapTapApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TapTap',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.outfitTextTheme(),
      ),
      home: Scaffold(
        body: GameWidget(
          game: TapTapGame(),
          overlayBuilderMap: {
            'MainMenu': (context, TapTapGame game) => MainMenu(game: game),
            'HUD': (context, TapTapGame game) => HUD(game: game),
            'GameOver': (context, TapTapGame game) => GameOverMenu(game: game),
            'LevelClear': (context, TapTapGame game) => Center(child: Text("LEVEL CLEAR", style: TextStyle(color: Colors.white, fontSize: 24, letterSpacing: 4))),
            'Credits': (context, TapTapGame game) => Center(child: Text("JOURNEY COMPLETE", style: TextStyle(color: Colors.white, fontSize: 24, letterSpacing: 4))),
          },
          initialActiveOverlays: const ['MainMenu'],
        ),
      ),
    );
  }
}
