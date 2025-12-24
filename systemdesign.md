# System Design — TapTap! (Android Game)

This document provides a comprehensive system design for TapTap!, a 2D arcade endless runner game built with Flutter and Flame.

## 1. Executive Summary
- **Game Type:** 2D Arcade / Endless Runner (Vertical)
- **Control Scheme:** One-Tap
- **Platform:** Android (Min SDK 30)
- **Engine:** Flutter + Flame
- **Orientation:** Portrait
- **Mode:** Offline (Single Scene)

---

## 2. Core Objective & Gameplay Loop
The player controls a character that must stay airborne and navigate through randomized obstacles for as long as possible. The game ends immediately upon collision with any obstacle or the ground.

### 2.1 Gameplay Loop
1.  **Idle State:** Game loads, awaiting user interaction.
2.  **Start:** Player taps the screen to begin.
3.  **Flap:** Each tap applies an instant upward impulse to the character.
4.  **Gravity:** Constant downward acceleration pulls the character towards the ground.
5.  **Obstacles:** Pipes move toward the player at a constant speed.
6.  **Scoring:** Passing an obstacle midpoint increases the score.
7.  **Collision:** Any contact with pipes or ground triggers Game Over.
8.  **Restart:** Player taps to reset and play again.

---

## 3. High-Level Architecture (Flame FCS)

The game utilizes the Flame Component System (FCS) for modularity and performance.

```mermaid
graph TD
    A[Flutter App] --> B[GameWidget]
    B --> C[TapTapGame - FlameGame]
    C --> D[BackgroundComponent - Parallax]
    C --> E[GroundComponent - Collision]
    C --> F[BirdComponent - Player]
    C --> G[PipeManager - Spawner]
    G --> H[PipePairComponent]
    C --> I[UI Overlays]
    I --> J[Main Menu / IDLE]
    I --> K[Game Over / Score HUD]
    C --> L[ScoreManager & SharedPreferences]
```

---

## 4. Game States
Defined using a discrete state machine to control game loop logic:

- **`INIT`**: Asset preloading and variable initialization.
- **`IDLE`**: Waiting for first input; character hovers in place.
- **`PLAYING`**: Physics active, obstacles spawning, scoring enabled.
- **`GAME_OVER`**: Gameplay frozen, final scores displayed, input resets game.

---

## 5. Game Entities

### 5.1 Player (Bird)
- **Physics:** Manual calculation (no heavy physics engine dependency).
- **Properties:** Position (x, y), Vertical Velocity (clamped).
- **Behavior:** `flap()` overrides velocity with upward impulse; `update()` applies constant gravity.
- **Collision:** Hitbox-based (Circle).

### 5.2 Obstacles (Pipes)
- **Structure:** Pair of pipes (top/bottom) with a randomized vertical gap.
- **Behavior:** Move left at constant speed; `removeFromParent` when off-screen.
- **Collision:** Rectangular hitboxes.

### 5.3 Environment
- **Ground:** Moving parallax component with a static collider at the top edge.
- **Background:** Visual-only looping parallax to create depth.

---

## 6. Systems & Mechanics

### 6.1 Physics Constants
| Constant | Description | Value (Approx) |
| :--- | :--- | :--- |
| `GRAVITY` | Downward acceleration | 800.0 |
| `JUMP_FORCE` | Upward impulse on tap | -250.0 |
| `PIPE_SPEED` | Horizontal obstacle speed | 200.0 |
| `GAP_SIZE` | Vertical gap between pipes | 160.0 |

### 6.2 Scoring & Storage
- **Trigger:** Score increments when the player passes the midpoint of a PipePair.
- **Persistence:** High score saved locally using `shared_preferences`.
- **Integrity:** Scoring is validated per frame; each obstacle scores exactly once.

---

## 7. Technical Specifications

### 7.1 UI & UX
- **Overlay System:** Use Flutter Widgets for UI (Main Menu, HUD, Game Over) overlaid on the `GameWidget`.
- **Input:** Single-tap detection across the entire screen.

### 7.2 Directory Structure
```text
lib/
├── main.dart             # Entry & Storage initialization
├── game/
│   ├── tap_tap_game.dart # Main Game Loop / State Management
│   └── config.dart       # Physics & Palette constants
├── components/
│   ├── bird.dart         # Player logic & physics
│   ├── pipe.dart         # Obstacle logic
│   ├── pipe_manager.dart # Spawning logic
│   └── ground.dart       # Movement & Collision logic
└── ui/
    ├── hud.dart          # Real-time Score
    └── overlays.dart     # Menu & Game Over widgets
```

---

## 8. Constraints & Non-Goals
- **Non-Goals:** No multiplayer, ads, analytics, or complex 3D rendering.
- **Constraints:** Target 60 FPS on mid-low range Android hardware. Memory usage must be minimized by avoiding runtime object allocation (pooling or reusing components).

## 9. Success Criteria
- **Responsiveness:** Playable within 1 tap from cold start.
- **Stability:** Zero frame drops during active gameplay.
- **Reliability:** Local high score persists across app restarts.
- **Efficiency:** Resource usage within target limits (< 25MB total size).

---
*Collaborative Design Version v2.0*
