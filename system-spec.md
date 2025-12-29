# System Specification — Project Echoes (Flutter + Flame)

## 1. Technology Stack
- **Framework:** Flutter (Stable)
- **Game Engine:** Flame
- **Language:** Dart
- **Platform:** Android (Primary Focus), iOS (Secondary)
- **Min SDK (Android):** 30 (Android 11)
- **Min iOS:** 15.0
- **Mode:** Offline (fokus pada privasi & atmosfer)

---

## 2. Application Characteristics
- **App Size Target:** < 30 MB (tambahan untuk asset audio ambient)
- **Orientation:** Portrait only
- **Frame Rate Target:** 60 FPS (Wajib stabil untuk sensasi *gliding*)
- **Visual Style:** Minimalist / Liminal Space Aesthetics
- **Architecture:** Single Game Scene dengan Overlay UI dinamis

---

## 3. Game Architecture

### Core Components
- **Game Loop (FlameGame):** Mengelola transisi 10 level secara seamless.
- **Player Component (Glider):** Menggunakan *Linear Damping* untuk pergerakan halus.
- **Obstacle Component (Pipes/Monoliths):** Bentuk rintangan berubah sesuai tema level.
- **Narrative Manager:** Sistem trigger teks berdasarkan progres level.
- **Atmosphere Controller:** Mengelola perubahan warna background & audio filter secara dinamis.
- **UI Overlay:** - Subliminal Text (Background Layer)
  - Safe Zone Dialog (Foreground Layer)
  - Death-Echoes (Game Over Screen)

---

## 4. Gameplay Mechanics (The "Fluid" Concept)

### Player (Glider)
- **Movement:** Semi-Gliding Physics (bukan loncatan agresif).
- **Forces:** - Gravity: Sangat rendah (Low-G feel).
  - Lift (Tap): Memberikan dorongan angkat yang halus (sine-wave easing).
  - Glide (Hold): Mempertahankan elevasi dengan penurunan perlahan.

### Narrative Flow (10 Levels)
- Game tidak berakhir berdasarkan skor, tapi **Progress Distance**.
- **Safe Zones:** Area tanpa rintangan di setiap akhir level (10 detik) untuk narasi kunci.
- **Auto-Pilot:** Karakter terbang otomatis saat narasi utama muncul.

---

## 5. Physics Rules
- **Smooth Damping:** Menghilangkan pergerakan patah-patah.
- **Velocity Clamping:** Membatasi kecepatan jatuh agar pemain punya waktu membaca teks.
- **Fixed Horizontal Speed:** Memastikan durasi musik dan teks sinkron sempurna.

---

## 6. Collision & Narrative Handling
- **Collision:** Bird vs Obstacle → Trigger "Death-Echoes" (Pesan kematian filosofis) -> Restart Level.
- **Narrative Trigger:** Teks muncul berdasarkan `%` jarak tempuh level (0.2, 0.5, 0.8).
- **Collision System:** Hitbox Flame (PolygonHitbox untuk akurasi tinggi).

---

## 7. Input System
- **Single Tap:** Memberikan sedikit *lift*.
- **Long Press:** Mekanik meluncur (*gliding*) untuk navigasi yang lebih presisi.
- **Contextual Input:** Input dinonaktifkan sementara saat "Safe Zone Narrative" berlangsung.

---

## 8. Narrative & Scoring
- **No Score Counter:** Menghilangkan angka skor di layar utama untuk menjaga imersi.
- **Journal System:** Menyimpan fragmen cerita yang sudah dibuka ke dalam `SharedPreferences`.
- **Level Progress:** Progress bar minimalis di bagian bawah layar.

---

## 9. Rendering & Aesthetics
- **Parallax Background:** 3-4 layer latar belakang untuk kedalaman visual.
- **Dynamic Palettes:** Transisi warna antar level (misal: Pastel -> Neon -> Dark Grey).
- **Subliminal Text Layer:** Teks narasi di-render di layer belakang rintangan dengan *opacity* 30%.

---

## 10. Audio (Critical Component)
- **Ambient Soundscapes:** Menggunakan `flame_audio`. Musik Lo-Fi/Ambient (Looping).
- **Adaptive Audio:** Filter *Low-Pass* aktif secara otomatis jika pemain mendekati rintangan.
- **Narrative SFX:** Suara bisikan atau distorsi kecil saat teks misteri muncul.

---

## 11. Storage
- **Local Only:** Menggunakan `shared_preferences`.
- **Data Stored:**
  - `current_level` (int)
  - `unlocked_fragments` (List<String>)
  - `settings_haptic` (bool)

---

## 12. Permissions & Privacy (US Compliance)
- **COPPA Ready:** Tidak mengumpulkan data personal.
- **Permissions:** - `VIBRATE`: Untuk haptic feedback (penting untuk feel game).
  - No Internet, No Tracking.

---

## 13. Performance Constraints
- **Sprite Batching:** Mengurangi beban render pada rintangan yang berulang.
- **Asset Preloading:** Semua teks dan audio per-level di-load saat transisi level.
- **Haptic Feedback:** Digunakan secara efisien (saat tap halus dan saat mati).

---

## 14. Non-Goals
- **No Ads/IAP:** Menjaga integritas cerita.
- **No Competitive Leaderboard:** Fokus pada refleksi diri pemain, bukan persaingan skor.
- **No Fast-Paced Action:** Menghindari elemen yang memicu adrenalin berlebih.  