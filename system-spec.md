# System Specification — Android Game (Flutter + Flame)

## 1. Technology Stack
- Framework: Flutter (Stable)
- Game Engine: Flame
- Language: Dart
- Platform: Android
- Min SDK: 30 (Android 11)
- Target Devices: Mid–Low range Android phones
- Mode: Offline

---

## 2. Application Characteristics
- App Size Target: < 25 MB
- Orientation: Portrait only
- Frame Rate Target: 60 FPS
- Single Scene Game
- No background services

---

## 3. Game Architecture

### Core Components
- Game Loop (FlameGame)
- Player Component (Bird)
- Obstacle Component (Pipe)
- Physics System
- Collision System
- Input Handler
- Score Manager
- UI Overlay (Score & Game Over)

---

## 4. Gameplay Mechanics

### Player (Bird)
- Vertical movement only
- Properties:
  - positionY
  - velocityY
- Forces:
  - Gravity (constant)
  - Flap impulse (on tap)

### Obstacles (Pipes)
- Spawned at fixed time intervals
- Move left at constant speed
- Randomized vertical gap
- Destroyed when off-screen

---

## 5. Physics Rules
- Gravity applied every frame
- Flap sets upward velocity
- Clamp max fall speed
- No horizontal movement for player

---

## 6. Collision Handling
- Bird vs Pipe → Game Over
- Bird vs Ground → Game Over
- Use Flame hitbox system
- Collision checked per frame

---

## 7. Input System
- Input Type: Single Tap
- Tap Behavior:
  - Idle → Start Game
  - Playing → Flap
  - Game Over → Restart

---

## 8. Scoring System
- Score increments when passing a pipe
- Each pipe scores once
- High score saved locally (SharedPreferences)

---

## 9. Rendering
- 2D sprites
- Static camera
- Resolution scaling via Flame viewport
- Simple looping background

---

## 10. Audio (Optional)
- Short sound effects only
- No background music (reduce load)
- Audio toggle in settings

---

## 11. Storage
- Local only
- Data Stored:
  - High Score (int)

---

## 12. Permissions
- No internet permission
- No external storage access

---

## 13. Performance Constraints
- Avoid heavy animations
- Avoid excessive sprite scaling
- Preload assets at startup
- Limit active components count

---

## 14. Non-Goals
- No ads
- No analytics
- No cloud save
- No multiplayer
