import 'package:flutter/material.dart';
import '../game/tap_tap_game.dart';
import '../game/config.dart';

enum MenuState { main, play, settings, credits }

class MainMenu extends StatefulWidget {
  final TapTapGame game;
  const MainMenu({super.key, required this.game});

  @override
  State<MainMenu> createState() => _MainMenuState();
}

class _MainMenuState extends State<MainMenu> {
  MenuState _state = MenuState.main;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black.withValues(alpha: 0.7),
      child: Center(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: _buildCurrentState(),
        ),
      ),
    );
  }

  Widget _buildCurrentState() {
    switch (_state) {
      case MenuState.main:
        return _buildMainView();
      case MenuState.play:
        return _buildPlayView();
      case MenuState.settings:
        return _buildSettingsView();
      case MenuState.credits:
        return _buildCreditsView();
    }
  }

  Widget _buildMainView() {
    return Column(
      key: const ValueKey('main'),
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset('assets/images/bird.png', width: 80, height: 60),
        const SizedBox(height: 20),
        ShaderMask(
          shaderCallback: (bounds) => const LinearGradient(
            colors: [Colors.white, Color(0xFFBDC3C7)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ).createShader(bounds),
          child: const Text(
            'TapTap',
            style: TextStyle(
              fontSize: 48,
              color: Colors.white,
              fontWeight: FontWeight.w900,
              letterSpacing: 4,
            ),
          ),
        ),
        const SizedBox(height: 60),
        _buildMenuButton('PLAY', () => setState(() => _state = MenuState.play)),
        _buildMenuButton('SETTINGS', () => setState(() => _state = MenuState.settings)),
        _buildMenuButton('CREDITS', () => setState(() => _state = MenuState.credits)),
      ],
    );
  }

  Widget _buildPlayView() {
    return Column(
      key: const ValueKey('play'),
      mainAxisSize: MainAxisSize.min,
      children: [
        const Text('SELECT LEVEL', style: TextStyle(color: Colors.white, letterSpacing: 6, fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 40),
        Container(
          width: 320,
          padding: const EdgeInsets.all(20),
          decoration: GamingStyles.glass(opacity: 0.1),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 5,
              childAspectRatio: 1,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
            ),
            itemCount: 10,
            itemBuilder: (context, index) {
              final level = index + 1;
              final isLocked = level > widget.game.lastReachedLevel;
              return GestureDetector(
                onTap: isLocked ? null : () => widget.game.startAtLevel(level),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  decoration: BoxDecoration(
                    color: isLocked ? Colors.white.withValues(alpha: 0.05) : Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: isLocked ? Colors.white10 : Colors.white38),
                  ),
                  child: Center(
                    child: isLocked 
                      ? Icon(Icons.lock_outline, size: 16, color: Colors.white.withValues(alpha: 0.2))
                      : Text(
                          '$level',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 40),
        _buildMenuButton('CONTINUE', () => widget.game.startAtLevel(widget.game.lastReachedLevel)),
        _buildMenuButton('BACK', () => setState(() => _state = MenuState.main)),
      ],
    );
  }

  Widget _buildSettingsView() {
    return ListenableBuilder(
      listenable: widget.game,
      builder: (context, _) => Container(
        width: 300,
        padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 24),
        decoration: GamingStyles.glass(opacity: 0.1),
        child: Column(
          key: const ValueKey('settings'),
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('SETTINGS', style: TextStyle(color: Colors.white, letterSpacing: 6, fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 48),
            _buildToggleRow(Icons.music_note_outlined, 'MUSIC', widget.game.isMusicEnabled, (v) => widget.game.toggleMusic(v)),
            const SizedBox(height: 12),
            _buildToggleRow(Icons.volume_up_outlined, 'SOUND', widget.game.isSoundEnabled, (v) => widget.game.toggleSound(v)),
            const SizedBox(height: 48),
            _buildMenuButton('BACK', () => setState(() => _state = MenuState.main)),
          ],
        ),
      ),
    );
  }

  Widget _buildToggleRow(IconData icon, String label, bool value, Function(bool) onChanged) {
    return Row(
      children: [
        Icon(icon, color: Colors.white70, size: 24),
        const SizedBox(width: 16),
        Text(label, style: const TextStyle(color: Colors.white, letterSpacing: 2, fontSize: 16, fontWeight: FontWeight.w500)),
        const Spacer(),
        Switch(
          value: value,
          onChanged: onChanged,
          activeThumbColor: Colors.white,
          activeTrackColor: Colors.white24,
          inactiveThumbColor: Colors.white24,
          inactiveTrackColor: Colors.black12,
        ),
      ],
    );
  }

  Widget _buildCreditsView() {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: GamingStyles.glass(opacity: 0.1),
      child: Column(
        key: const ValueKey('credits'),
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('CREDITS', style: TextStyle(color: Colors.white, letterSpacing: 4, fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 40),
          const Text(
            'Developed as an experiment in\narcade game design.\n\nMusic & Sound: TapTap Lab',
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70, fontSize: 16, fontWeight: FontWeight.w300, height: 1.6),
          ),
          const SizedBox(height: 60),
          _buildMenuButton('BACK', () => setState(() => _state = MenuState.main)),
        ],
      ),
    );
  }

  Widget _buildMenuButton(String label, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          width: 220,
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: GamingStyles.glass(opacity: 0.15),
          child: Center(
            child: Text(
              label,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                letterSpacing: 4,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }


}
