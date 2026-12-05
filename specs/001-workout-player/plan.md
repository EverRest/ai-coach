# Implementation Plan: Workout Player

**Branch**: `001-workout-player` | **Date**: 2026-12-05 | **Spec**: [spec.md](spec.md)

**Input**: Feature specification from `/specs/001-workout-player/spec.md`

## Summary

Build the first runnable app: a boxing workout player for Android and iOS. A pure Dart
engine expands a Workout JSON (v1) into a timeline. It computes the position from a
monotonic clock and builds the cue list for each segment. A thin Flutter app plays signals
and voice over other audio, runs with the screen locked, survives interruptions and saves
sessions to a local SQLite database. There is no backend in this feature.

## Technical Context

**Language/Version**: Dart 3.13 / Flutter 3.47 (installed: 3.47.3)

**Primary Dependencies**: `audio_session`, `just_audio`, `flutter_tts`, `audio_service`,
`drift` (`sqlite3` 3.x bundles SQLite), `wakelock_plus`, `flutter_localizations`. Engine
package: no dependencies except `test`.

**Storage**: SQLite through drift on the device: `sessions`, `run_snapshot`, `settings`.
Bundled workouts as JSON assets.

**Testing**: `dart test` for the engine (TDD, fake clock, fixed random seeds). `flutter test`
for the controller and the DB. A manual device checklist in [quickstart.md](quickstart.md)
for audio, background and interruptions.

**Target Platform**: iOS 16+ and Android 8.0+ (API 26+), phones.

**Project Type**: mobile app + local Dart package (monorepo).

**Performance Goals**: drift < 0.5 s per 2 h (SC-001); a signal within 100 ms of its due time
(SC-002); UI 60 fps on the player screen.

**Constraints**: offline only; background execution with the screen locked; other audio
mixes and ducks, never stops; battery use < 10% per hour of workout.

**Scale/Scope**: 1 user (Phase 0); 5 screens (home, quick timer, workout list and detail,
player, summary) + settings; 3 bundled workouts.

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

| Principle | Status | Evidence |
|---|---|---|
| I. Offline-first | PASS | No network code. SQLite is the source of truth. |
| II. One workout schema | PASS | [contracts/workout.schema.json](contracts/workout.schema.json) v1, validator in the engine. Quick timer converts to the same schema. |
| III. One movement vocabulary | PASS | Engine vocabulary with lead/rear ids and stance resolution. |
| IV. AI reports measured facts | N/A | No AI in this feature. |
| V. Test-first | PASS | Engine (validate, expand, position, cues, speech) and the controller are TDD. |
| VI. Framework-independent core | PASS | `packages/player_engine` is pure Dart with no Flutter import. |
| VII. Privacy | PASS | No data leaves the device. |
| VIII. Solo-dev simplicity | PASS | No state framework, no repository layer, settings in one key-value table. |
| IX. Localization-ready | PASS | ARB for UI; vocabulary phrases keyed by locale. |
| X. Original content | PASS | Sample workouts are the developer's own plans, rewritten. |

**Post-design re-check**: PASS. No violations. Complexity Tracking is empty.

## Project Structure

### Documentation (this feature)

```text
specs/001-workout-player/
├── plan.md
├── research.md
├── data-model.md
├── quickstart.md
├── contracts/
│   └── workout.schema.json
└── tasks.md             # /speckit-tasks output
```

### Source Code (repository root)

```text
packages/
└── player_engine/                 # pure Dart, no Flutter
    ├── lib/
    │   ├── player_engine.dart     # public exports
    │   └── src/
    │       ├── workout.dart       # Workout/Block/Segment models + fromJson/toJson
    │       ├── validate.dart      # schema + cross-field rules → errors, warnings
    │       ├── timeline.dart      # expand(), positionAt()
    │       ├── cues.dart          # buildCues() with seeded Random (research R9)
    │       ├── vocabulary.dart    # tokens: id, category, name, say ({lead}/{rear})
    │       ├── speech.dart        # combo → spoken text for a stance
    │       ├── quick_timer.dart   # quick timer values → Workout
    │       └── player.dart        # state machine over a Clock interface
    └── test/                      # one test file per src file

app/                               # Flutter app
├── lib/
│   ├── main.dart
│   ├── db.dart                    # drift tables: sessions, run_snapshot, settings
│   ├── audio.dart                 # session config, silent loop, signals, TTS, ducking
│   ├── background.dart            # audio_service handler, lock screen media item
│   ├── player_controller.dart     # engine + clock + audio + snapshot, ChangeNotifier
│   ├── screens/
│   │   ├── home_screen.dart
│   │   ├── quick_timer_screen.dart
│   │   ├── workouts_screen.dart   # list + detail
│   │   ├── player_screen.dart
│   │   ├── summary_screen.dart
│   │   └── settings_screen.dart
│   └── l10n/app_en.arb
├── assets/
│   ├── workouts/                  # bag_intervals.json, angles_rhythm.json, daily_technique_15.json
│   └── sounds/                    # silence.m4a, work.wav, rest.wav, warning.wav, finish.wav
└── test/
```

**Structure Decision**: a monorepo with `packages/player_engine` (pure Dart, TDD core) and
`app/` (Flutter shell). The backend (`backend/`) comes in feature 004. This layout follows
constitution VI: the engine has no UI or platform code, so the AI generator and the import
validation can reuse it later.

## Implementation Order

1. **Spikes on real devices** (research R2, R3): a minimal Flutter app with a silent loop,
   one TTS phrase every 5 s with ducking, music from another app, screen locked, 2 hours.
   Stop and report if the exit criteria fail.
2. **Engine, TDD**: workout models + validate → timeline expand / positionAt → quick timer
   mapping → vocabulary + speech → cues → player state machine.
3. **App shell**: drift DB, settings, bundled workouts, workout list and detail.
4. **Player**: controller + audio + background + lock screen + interruptions + snapshot.
5. **Summary and sessions**: summary screen, ratings, session save rule.
6. **Device validation**: [quickstart.md](quickstart.md) checklist on one iPhone and one
   Android phone.

## Risks

| Risk | Impact | Mitigation |
|---|---|---|
| iOS suspends the app in the background | player useless | Spike R2 first; fallback: local notifications for phase signals only |
| Ducking stays on or does not work | bad UX with music | Spike R3; fallback: mix with no ducking + louder signals |
| TTS latency on first phrase | late first call | preload TTS before start; speak a silent warm-up phrase |
| Laravel for Rust beta | none here | no backend in this feature |

## Complexity Tracking

No violations.
