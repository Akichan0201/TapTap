# System Design — Project Echoes

This document provides a comprehensive system design for **Project Echoes**, a minimalist, narrative-driven atmospheric game built with Flutter and Flame.

## 1. Executive Summary
- **Project Name:** Project Echoes
- **Genre:** Narrative Atmospheric / Physics-based Glider
- **Visual Aesthetic:** Liminal Space / Minimalist
- **Platform:** Android (Primary), iOS
- **Engine:** Flutter + Flame
- **Mode:** Offline (Privacy & Atmosphere Focus)
- **Primary Goal:** Narrative progression through 10 distinct levels.

---

## 2. Core Objective & Gameplay Loop
Unlike traditional arcade games, *Project Echoes* focuses on a journey through atmospheric environments. Players navigate a "Glider" through liminal spaces to uncover fragments of a mysterious story.

### 2.1 Gameplay Loop
1.  **Level Start:** Assets for the current level (audio, text, colors) are preloaded.
2.  **Gliding:** Player navigates obstacles using a low-gravity "fluid" physics system.
3.  **Narrative Triggers:** Philosophical text fragments appear at 20%, 50%, and 80% level distance.
4.  **Safe Zone:** Reaching 100% distance triggers a "Safe Zone" where controls are automated for a key narrative sequence.
5.  **Level Transition:** Seamless transition to the next atmospheric theme.
6.  **Death-Echoes:** Upon collision, player receives a "Death-Echo" message and restarts the current level.

---

## 3. System Architecture (Flame FCS)

The game utilizes the Flame Component System (FCS) to manage the atmospheric and narrative layers.

```mermaid
graph TD
    A[Flutter App] --> B[GameWidget]
    B --> C[EchoesGame - FlameGame]
    C --> D[AtmosphereController]
    C --> E[NarrativeManager]
    C --> F[GliderComponent - Player]
    C --> G[ObstacleManager - Monoliths]
    C --> H[ParallaxBackground]
    
    D --> D1[Dynamic Palette Swapper]
    D --> D2[Adaptive Audio Filter]
    
    E --> E1[Subliminal Text Overlay]
    E --> E2[Safe Zone Dialogs]
    E --> E3[Journal Persistence]
    
    F --> F1[Lift/Glide Physics]
    
    G --> G1[Level-Specific Rintangan]
```

---

## 4. Game States
- **`PRELOADING`**: Loading level-specific audio and text fragments.
- **`PLAYING`**: Active navigation, background narrative visible.
- **`SAFE_ZONE`**: Auto-pilot active, foreground narrative focus.
- **`DEATH_ECHOES`**: Post-collision state showing philosophical messages.
- **`TRANSITIONING`**: Dynamic color and audio shifting between levels.

---

## 5. Technical Specifications

### 5.1 Physics: "The Fluid Feel"
The glider uses specialized physics to create a dreamy, low-gravity sensation:
- **Linear Damping:** Applied to prevent jerky movements.
- **Lift (Tap):** A sine-wave based upward impulse.
- **Glide (Hold):** Variable descent rate to allow precise navigation.
- **Velocity Clamping:** Hard limits on downward speed to ensure players can read background text.

### 5.2 Narrative Handling
- **Subliminal Layer:** Narrative text rendered at 30% opacity behind obstacles.
- **Trigger Logic:** `distance_traveled / total_level_distance` determines text appearance.
- **Safe Zones:** 10-second intervals at level-end with zero obstacles.

### 5.3 Audio System
- **Engine:** `flame_audio`.
- **Adaptive Filter:** A Low-Pass filter that modulates based on the proximity of the `Glider` to an `Obstacle`.
- **Global Ambient:** Continuous looping soundscapes that evolve per level.

---

## 6. Data Storage & Persistence
Using `shared_preferences` for a simple, offline-first approach:
- `current_level`: Index of the player's progress (1-10).
- `unlocked_fragments`: A list of story IDs collected for the persistent Journal.
- `settings_haptic`: User preference for vibration feedback.

---

## 7. Performance & Assets
- **Target Size:** < 30MB (optimized audio compression is critical).
- **Target FPS:** 60 FPS (required for physics smoothness).
- **Optimization:** Use of `SpriteBatch` for repeating monolith structures to minimize draw calls.

---

## 8. Non-Goals
- No Multiplayer or Social Leaderboards.
- No Advertisements or In-App Purchases.
- No Scoring System (Success is measured by journey, not points).

---
*Project Echoes System Design v1.0 — Derived from system-spec.md*
