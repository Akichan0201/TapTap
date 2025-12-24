# TapTap! Implementation TODO List

This list follows the architecture and requirements defined in `systemdesign.md`.

## Phase 1: Project Setup & Assets
- [x] **1.1 Initialize Project**
  - [x] Run `flutter create .`.
  - [x] Add dependencies to `pubspec.yaml`: `flame`, `shared_preferences`, `google_fonts`.
- [x] **1.2 Asset Preparation**
  - [x] Create `assets/images/` and `assets/audio/` directories.
  - [x] Add bird, pipe, background, and ground sprites.
  - [x] Add sound effects (flap, hit, score).
  - [x] Register assets in `pubspec.yaml`.
- [x] **1.3 Folder Structure**
  - [x] Create `lib/game/`, `lib/components/`, and `lib/ui/` directories.

## Phase 2: Core Game Architecture
- [x] **2.1 Configuration**
  - [x] Create `lib/game/config.dart` with `GRAVITY`, `JUMP_FORCE`, `PIPE_SPEED`, and `GAP_SIZE`.
- [x] **2.2 Game Engine**
  - [x] Create `lib/game/tap_tap_game.dart`.
  - [x] Implement `FlameGame` with `HasCollisionDetection` and `TapDetector`.
  - [x] Define `GameState` enum (`init`, `idle`, `playing`, `gameOver`).

## Phase 3: Components & World
- [x] **3.1 Background & Ground**
  - [x] Implement `BackgroundComponent` (Parallax).
  - [x] Implement `GroundComponent` with `RectangleHitbox` and scroll logic.
- [x] **3.2 Player (Bird)**
  - [x] Implement `BirdComponent` with `CircleHitbox`.
  - [x] Implement manual physics in `update()`: `velocity.y += gravity * dt`.
  - [x] Implement `flap()` function.
- [x] **3.3 Obstacles (Pipes)**
  - [x] Implement `PipeComponent` with `RectangleHitbox`.
  - [x] Implement `PipePairComponent` to manage top and bottom pipes with a gap.
  - [x] Create `PipeManager` to spawn pipes at fixed intervals.

## Phase 4: Gameplay Systems
- [x] **4.1 Collision Logic**
  - [x] Implement `onCollision` in `BirdComponent`.
  - [x] Trigger `game.gameOver()` on contact with pipes or ground.
- [x] **4.2 Scoring System**
  - [x] Implement logic in `PipePairComponent` to detect when bird passes it.
  - [x] Update `currentScore` and play "score" sound.
- [x] **4.3 Local Storage**
  - [x] Implement `SharedPreferences` service to save/load high scores.

## Phase 5: UI & Overlays
- [x] **5.1 HUD**
  - [x] Create `lib/ui/hud.dart` to show current score during gameplay.
- [x] **5.2 Menus**
  - [x] Create `lib/ui/main_menu.dart` (Idle state).
  - [x] Create `lib/ui/game_over.dart` (Score display & Restart button).
- [x] **5.3 Integration**
  - [x] Register overlays in `TapTapGame`.
  - [x] Toggle overlays based on `GameState`.

## Phase 6: Polish & Verification
- [x] **6.1 Audio Integration**
  - [x] Added `flame_audio` dependency.
  - [x] Add sound triggers for flap, collision, and scoring.
- [x] **6.2 Performance Tuning**
  - [x] Ensure 60 FPS on target device.
  - [x] Verify that assets are preloaded during `INIT` state.
- [x] **6.3 Final Success Check**
  - [x] Test game loop continuity.
  - [x] Verify local storage persistence.
