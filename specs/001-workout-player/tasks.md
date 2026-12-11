---

description: "Task list for feature 001-workout-player"
---

# Tasks: Workout Player

**Input**: Design documents from `/specs/001-workout-player/`

**Prerequisites**: [plan.md](plan.md), [spec.md](spec.md), [research.md](research.md),
[data-model.md](data-model.md), [contracts/workout.schema.json](contracts/workout.schema.json),
[quickstart.md](quickstart.md)

**Tests**: REQUIRED. Constitution V makes TDD mandatory for the engine and the controller.
Write each test task first, run it, see it fail, then do the implementation task.

**Organization**: Tasks are grouped by user story. Each story is an independent increment.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: can run in parallel (different files, no dependency on an open task)
- **[Story]**: the user story of the task (US1–US5)

## Path Conventions

- Engine (pure Dart): `packages/player_engine/lib/src/`, tests in `packages/player_engine/test/`
- App (Flutter): `app/lib/`, tests in `app/test/`
- Throwaway spike: `spikes/background_audio/` (delete after the gate)

---

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: create the monorepo, the engine package and the Flutter app.

- [X] T001 Create the folders `packages/`, `app/`, `spikes/` and add `README.md` at the repo root with one paragraph per folder (purpose, how to test)
- [X] T002 Create the pure Dart package with `dart create -t package packages/player_engine`; set `name: player_engine`, SDK `^3.13.0`, dev dependency `test` only in `packages/player_engine/pubspec.yaml`; delete the generated example code
- [X] T003 Create the Flutter app with `flutter create --org com.aicoach --project-name ai_coach --platforms ios,android app`; add a path dependency on `../packages/player_engine` in `app/pubspec.yaml`
- [X] T004 Add app dependencies in `app/pubspec.yaml`: `audio_session`, `just_audio`, `flutter_tts`, `audio_service`, `drift`, `path_provider`, `path`, `wakelock_plus`, `uuid`, `flutter_localizations` (sdk), `intl`; dev: `drift_dev`, `build_runner`. Use the latest stable versions and record them
- [X] T005 [P] Configure lints: `analysis_options.yaml` with `package:lints/recommended.yaml` in `packages/player_engine/` and `package:flutter_lints/flutter.yaml` in `app/`; enable `strict-casts` and `strict-raw-types`
- [X] T006 [P] iOS config in `app/ios/Runner/Info.plist`: `UIBackgroundModes` = `audio`; set minimum iOS 16 in `app/ios/Podfile` and the Xcode project
- [X] T007 [P] Android config in `app/android/app/src/main/AndroidManifest.xml`: permissions `WAKE_LOCK`, `FOREGROUND_SERVICE`, `FOREGROUND_SERVICE_MEDIA_PLAYBACK`, `POST_NOTIFICATIONS`; the `audio_service` service and receiver entries from its README; `minSdk 26` in `app/android/app/build.gradle(.kts)`
- [X] T008 [P] Add sound assets in `app/assets/sounds/`: `silence.m4a` (10 s of silence, loopable), `work.wav`, `rest.wav`, `warning.wav`, `finish.wav` (each < 1 s, original or CC0); register `assets/sounds/` and `assets/workouts/` in `app/pubspec.yaml`
- [X] T009 [P] Set up localization: `app/l10n.yaml`, `app/lib/l10n/app_en.arb` with the strings of this feature, `generate: true` in `app/pubspec.yaml`

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: prove background audio (gate), then build the engine core, storage, audio and the
player screen shell that every story uses.

**⚠️ CRITICAL**: no user story work starts before this phase is complete. If T010–T012 fail,
stop and report (plan.md Risks).

### Spike gate (research R2, R3)

- [X] T010 Build a throwaway Flutter app in `spikes/background_audio/`: `audio_session` category `playback` + `mixWithOthers`, a `just_audio` silent loop, a `flutter_tts` phrase every 5 s, before each phrase switch options to `duckOthers` and after it back to `mixWithOthers` (iOS); on Android request transient focus "may duck" per phrase
- [ ] T011 Run the spike on a real iPhone and a real Android phone for 2 hours with music from another app and the screen locked; log each due time and actual time to `timing.log` in the app documents folder of `spikes/background_audio/`
- [ ] T012 Write the result in `specs/001-workout-player/research.md` under R2 and R3 ("Spike result": devices, max lateness, battery %/h, ducking behavior); PASS = lateness ≤ 100 ms, music never stops, ducks and returns ≤ 1 s, battery < 10%/h. On PASS delete `spikes/background_audio/`

### Engine core (TDD)

- [X] T013 [P] Write tests for the models in `packages/player_engine/test/workout_test.dart`: parse and serialize the 3 sample workouts and the schema example; defaults `repeat = 1`, `cues = beeps`, `partner = false`, `warning_s = 10`; unknown fields rejected
- [X] T014 [P] Write tests for validation in `packages/player_engine/test/validate_test.dart`. Errors: `version` must be `1`; `title` "1–120 chars"; `blocks` "1 or more"; `repeat` "1–100"; `rest_between_s` "1–600"; `duration_s` "1–7200"; `cue_every_s` "min ≥ 2, max ≥ min" and "needs `cues = voice`"; `cue_script` "`0 < at_s < duration_s`; ascending `at_s`"; `intensity` "0–1, min ≤ max"; `warning_s` "less than `duration_s`"; `equipment` and `drill` "work only"; `self_rating_criteria` "0–8 items". Each error has a JSON path, for example `blocks[2].segments[0].duration_s`. Warning (not error): unknown token in a drill, a combo or a pool
- [X] T015 [P] Write tests for the timeline in `packages/player_engine/test/timeline_test.dart`: `expand()` of a block with `repeat 18` and segments work 10 s + rest 10 s gives 36 items; `rest_between_s` is inserted between repetitions and not after the last; each item has `index, block_index, block_title, rep, rep_count, segment, start_ms, end_ms`; `total_ms`; `positionAt(elapsed_ms)` returns `{item, remaining_ms, finished}` at boundaries (0, exact start, last ms, total, beyond total)
- [X] T016 Implement models with `fromJson` / `toJson` in `packages/player_engine/lib/src/workout.dart` (make T013 pass)
- [X] T017 Implement `validate(Map json) → ValidationResult {errors, warnings}` in `packages/player_engine/lib/src/validate.dart` (make T014 pass)
- [X] T018 Implement `expand()` and `positionAt()` with binary search in `packages/player_engine/lib/src/timeline.dart` (make T015 pass)
- [X] T019 Write tests for the player state machine in `packages/player_engine/test/player_test.dart` with a `FakeClock`: `idle → running → paused → running → finished`; `stop` from running and paused; `skip` marks the item skipped and jumps to the next start; `restartSegment` jumps to the current start; `events(from_ms, to_ms)` returns `phase_start` for each item start and `warning` at `end_ms - warning_s` (none if `warning_s = 0`) and `finish` at `total_ms`; completed and skipped index lists
- [X] T020 Implement `Clock` (interface + `StopwatchClock`) and `Player` in `packages/player_engine/lib/src/player.dart` (make T019 pass); position comes only from elapsed time (research R1)
- [X] T021 Export the public API in `packages/player_engine/lib/player_engine.dart`

### App foundation

- [X] T022 Create the drift database in `app/lib/db.dart` with table `settings` (key text PK, value text) and typed getters/setters for `stance` (default `orthodox`), `voice_enabled` (true), `keep_screen_on` (true), `quick_timer` (JSON, default `{rounds: 3, work_s: 180, rest_s: 60, prep_s: 10, warning_s: 10}`); run `build_runner`
- [X] T023 [P] Write a DB test in `app/test/db_test.dart` with an in-memory database: defaults are returned; set and get each setting
- [X] T024 (code from the spike design; unproven on a device until T011-T012) Implement `app/lib/audio.dart`: configure the session (category `playback`, `mixWithOthers`), start and stop the silent loop, play a signal by type (`work`, `rest`, `warning`, `finish`) with a separate `just_audio` player per sound, preloaded; use the setup that passed the spike
- [X] T025 Implement `app/lib/background.dart`: an `audio_service` handler that holds the foreground service and publishes a media item (title = phase + block, duration and position = current segment) (research R5)
- [X] T026 Write controller tests in `app/test/player_controller_test.dart` with `FakeClock` and fake audio: the controller polls every 50 ms, plays each engine event once, never twice after pause/resume, and exposes `PlayerView {phase, block_title, remaining_ms, rep, rep_count, next, drill, equipment, note, partner}`
- [X] T027 Implement `app/lib/player_controller.dart` as a `ChangeNotifier` that joins `Player`, `StopwatchClock`, `audio.dart` and `background.dart` (make T026 pass)
- [X] T028 Implement the player screen shell in `app/lib/screens/player_screen.dart`: large remaining time (readable at 2 m), background color per phase (work, rest, prep), block title, Start; use only `PlayerView`
- [X] T029 Implement the app shell in `app/lib/main.dart` and `app/lib/screens/home_screen.dart`: open the DB, start `audio_service`, home with buttons "Quick timer" and "Workouts", plain `Navigator` routes

**Checkpoint**: the engine tests pass; a hard-coded workout runs on a device with signals in the background.

---

## Phase 3: User Story 1 - Quick round timer (Priority: P1) 🎯 MVP

**Goal**: a reliable round timer with presets that works with the screen locked and music.

**Independent Test**: start "12 × 3 min", lock the screen, play music, train 3 rounds; each signal is on time (quickstart Q1–Q3).

- [X] T030 [P] [US1] Write tests in `packages/player_engine/test/quick_timer_test.dart`: values `{rounds, work_s, rest_s, prep_s, warning_s}` map to 2 blocks ("Get ready" prep; "Rounds" with `repeat = rounds`, `rest_between_s = rest_s`, work segment with `warning_s`, `cues = beeps`); `prep_s = 0` omits block 1; presets 3 × 3 min, 12 × 3 min, 10 s / 10 s × 18, Tabata 20 s / 10 s × 8 produce valid workouts
- [X] T031 [US1] Implement `quickTimerWorkout(values)` and `quickTimerPresets` in `packages/player_engine/lib/src/quick_timer.dart` (make T030 pass); export it
- [X] T032 [US1] Implement `app/lib/screens/quick_timer_screen.dart`: preset chips, steppers for rounds, work, rest, prep, warning; Start opens the player; load and save the last values through `db.dart` (FR-001–FR-003)
- [X] T033 [US1] Make the home "Quick timer" button start the last quick timer values in 2 taps or fewer: tap 1 opens the screen with the last values, tap 2 Start (FR-004) in `app/lib/screens/home_screen.dart`
- [X] T034 [US1] Show the lock screen status (FR-021) by publishing the media item on each item change and each pause in `app/lib/player_controller.dart`
- [ ] T035 [US1] Run quickstart Q1, Q2, Q3 on both phones and record results in `specs/001-workout-player/quickstart.md` (append a "Results" table)

**Checkpoint**: the developer can train with the quick timer.

---

## Phase 4: User Story 2 - Run a structured workout (Priority: P1)

**Goal**: run multi-block workouts with intervals, equipment and drills.

**Independent Test**: run "Bag intervals"; all 6 blocks run in order with correct durations and drills (quickstart Q4).

- [X] T036 [P] [US2] Write the sample workout `app/assets/workouts/bag_intervals.json` from the developer's 6-round plan: shadow jab only; bag jab only; bag all punches 10/10 × 18; bag hooks + uppercuts (`3,4,5,6`) 10/10 × 18; bag jab + cross 10/10 × 18; bag all punches; jump rope 600 s
- [X] T037 [P] [US2] Write the sample workout `app/assets/workouts/angles_rhythm.json` (advanced, original wording) with blocks warm-up, rhythm, angles, pivots, shifts, explosive attacks, defense to counter, bag (4 × 180 s with `cue_script` at 30/60/90/120/150 s), pads (`partner: true`), shadow; `self_rating_criteria`: "Balance after pivot", "Stance after punches", "Angle exit speed", "Guard after combinations", "Accuracy on the move", "Distance control"
- [X] T038 [P] [US2] Write the sample workout `app/assets/workouts/daily_technique_15.json`: stance 120 s, footwork 180 s, pivots 180 s, slips/rolls 180 s, shifts with jab-cross 120 s, free 120 s
- [X] T039 [P] [US2] Write a test in `packages/player_engine/test/samples_test.dart` that loads the 3 sample files from `app/assets/workouts/` and validates them with 0 errors (FR-011)
- [X] T040 [US2] Implement `app/lib/screens/workouts_screen.dart`: list of bundled workouts (title, level, total time, equipment); detail with tips, blocks, segments, total time; Start; if validation fails, show the first error path and block Start (FR-008)
- [X] T041 [US2] Extend `app/lib/screens/player_screen.dart`: equipment, drill (punch chips, combo chips, exercise name), repetition counter "n / N", next segment, note, partner instructions when `partner = true` (FR-009, US2-5)
- [X] T042 [US2] Add a workout overview sheet in `app/lib/screens/player_screen.dart`: total time, time left, list of items with the current one marked (US2-4)
- [ ] T043 [US2] Run quickstart Q4 on both phones and record the result in `specs/001-workout-player/quickstart.md`

**Checkpoint**: the developer can run real programs.

---

## Phase 5: User Story 3 - Voice cues during work (Priority: P2)

**Goal**: coach-like voice calls: combos, directions, rhythm, timed phase cues, stance-aware.

**Independent Test**: a 120 s segment with 4 combos and 4–7 s; only these combos are called, gaps 4–7 s, none in the last 2 s (quickstart Q5, Q6).

- [X] T044 [P] [US3] Write tests in `packages/player_engine/test/speech_test.dart`: vocabulary contains every token of `docs/seed/tokens.yaml`; `{lead}`/`{rear}` resolve to left/right for orthodox and right/left for southpaw; `3b` → "left hook to the body" (orthodox); a combo string becomes a phrase joined by commas; an unknown token returns `null` speech and its raw text for display
- [X] T045 [US3] Implement `packages/player_engine/lib/src/vocabulary.dart` (const list from `docs/seed/tokens.yaml`: id, category, name, say) and `packages/player_engine/lib/src/speech.dart` (make T044 pass)
- [X] T046 [P] [US3] Write tests in `packages/player_engine/test/cues_test.dart` with fixed seeds: gaps within `cue_every_s`; source order `cue_pool` → `drill.combos` → `drill.punches` → none; no call starts in the last 2 s; a call within 1.5 s of a timed cue or a phase signal is dropped; timed cues at `at_s`; `cues = beeps` or `silent` → no speech; a segment shorter than the minimum gap → no call; 180 s with 4–7 s gives 25–45 calls (SC-005)
- [X] T047 [US3] Implement `buildCues(item, seed, stance)` in `packages/player_engine/lib/src/cues.dart` and merge cue events into `Player.events()` in `packages/player_engine/lib/src/player.dart` (make T046 pass)
- [X] T048 [US3] Add TTS to `app/lib/audio.dart`: preload `flutter_tts` with the app locale before Start, warm-up phrase, `speak(text)` with ducking around each phrase (research R3); skip speech when `voice_enabled = false`
- [X] T049 [US3] Add a settings screen `app/lib/screens/settings_screen.dart`: stance (orthodox/southpaw), voice on/off, keep screen on; the controller reads stance at each segment start (edge case: stance change during pause)
- [ ] T050 [US3] Run quickstart Q5 and Q6 on both phones and record the results in `specs/001-workout-player/quickstart.md`

---

## Phase 6: User Story 4 - Control and interruptions (Priority: P2)

**Goal**: pause, skip, restart, stop; survive calls and app kills; no accidental touches.

**Independent Test**: a phone call pauses the workout; after a force-close the app offers resume (quickstart Q7–Q9).

- [X] T051 [US4] Add the `run_snapshot` table to `app/lib/db.dart`: `workout_json`, `item_index`, `active_ms`, `completed`, `skipped` (JSON int[]), `saved_at`; 0 or 1 row; run `build_runner`
- [X] T052 [P] [US4] Write tests in `app/test/snapshot_test.dart`: the controller saves a snapshot every 5 s and on each item change; on start, a snapshot younger than 12 h produces a resume offer at the start of `item_index`; an older one is deleted; a finished, stopped or saved workout deletes it
- [X] T053 [US4] Implement snapshot save, the resume offer and resume in `app/lib/player_controller.dart` and a resume dialog in `app/lib/screens/home_screen.dart` (make T052 pass; FR-023)
- [X] T054 [US4] Add controls in `app/lib/screens/player_screen.dart`: pause/resume, skip, restart segment, stop with a confirmation (FR-019)
- [X] T055 [US4] Add the touch lock in `app/lib/screens/player_screen.dart`: locked by default during a workout; a 1 s long press on the lock icon unlocks the controls for 5 s (FR-024, research R12)
- [X] T056 [US4] Pause on audio interruption start, no auto-resume (FR-022, research R6) in `app/lib/player_controller.dart`; keep the workout running and route sound to the speaker when headphones disconnect
- [X] T057 [US4] Keep the screen on with `wakelock_plus` while a workout runs and `keep_screen_on = true` (FR-025) in `app/lib/player_controller.dart`
- [ ] T058 [US4] Warn before Start when the phone is in silent mode (iOS ring switch: show a hint; Android: check ringer mode) in `app/lib/screens/player_screen.dart`
- [ ] T059 [US4] Run quickstart Q7, Q8, Q9 on both phones and record the results in `specs/001-workout-player/quickstart.md`

---

## Phase 7: User Story 5 - Session summary and self-rating (Priority: P3)

**Goal**: save each session with effort, note and ratings.

**Independent Test**: finish a workout, enter effort 7 and two ratings; the session shows in history (quickstart Q10, Q11).

- [X] T060 [US5] Add the `sessions` table to `app/lib/db.dart`: `id` (uuid PK), `workout_id`, `workout_json`, `started_at`, `ended_at` (UTC), `active_ms`, `completed`, `skipped` (JSON int[]), `stop_reason` (`finished`, `stopped`), `effort` (int? "1–10"), `note` (text?), `ratings` (JSON {criterion: "1–5"}); run `build_runner`
- [X] T061 [P] [US5] Write tests in `app/test/sessions_test.dart`: a run with `active_ms` ≤ 60 000 saves nothing; a longer run saves all fields; effort outside 1–10 and ratings outside 1–5 are rejected; closing the summary with no input saves the session with null effort and empty ratings
- [X] T062 [US5] Implement the session save in `app/lib/player_controller.dart` and `app/lib/db.dart` (make T061 pass; FR-026, FR-028)
- [X] T063 [US5] Implement `app/lib/screens/summary_screen.dart`: total time, completed rounds, completed and skipped segments; effort 1–10; note; a 1–5 rating per `self_rating_criteria`; Save and Close (FR-027)
- [X] T064 [US5] Add a simple history list (date, workout, active time, effort) on `app/lib/screens/home_screen.dart` that opens a read-only session view
- [ ] T065 [US5] Run quickstart Q10 and Q11 on both phones and record the results in `specs/001-workout-player/quickstart.md`

---

## Phase 8: Polish & Cross-Cutting Concerns

- [X] T066 [P] Move every UI string of `app/lib/screens/*.dart` to `app/lib/l10n/app_en.arb`; verify no hard-coded user-visible string remains (FR-018)
- [X] T067 [P] Add basic accessibility: semantic labels on controls, minimum touch target 48 dp, text scale up to 1.5× on the player screen in `app/lib/screens/*.dart`
- [ ] T068 Run quickstart Q12 (2-hour drift < 0.5 s) and Q13 (battery < 10%/h) on both phones and record the results
- [X] T069 Run `dart test` in `packages/player_engine`, `flutter test` and `flutter analyze` in `app`; fix all failures and warnings
- [X] T070 Update `README.md` with run, test and release-build commands; tick the done items in `specs/001-workout-player/checklists/requirements.md` notes
- [ ] T071 Start SC-004: the developer logs 10 real sessions; record any lost session as a bug in `specs/001-workout-player/quickstart.md` (Results table)

---

## Dependencies & Execution Order

### Phase dependencies

- **Setup (1)**: no dependency.
- **Foundational (2)**: needs Setup. The spike gate (T010–T012) blocks T024–T029. Engine tasks
  T013–T021 can run during the spike.
- **US1 (3)** and **US2 (4)**: need Foundational. They are independent of each other.
- **US3 (5)**: needs Foundational. It uses the US2 sample workouts for manual tests only.
- **US4 (6)**: needs Foundational.
- **US5 (7)**: needs Foundational. T063 uses `self_rating_criteria` from T037 for manual tests.
- **Polish (8)**: after the stories you ship.

### Story completion order

```text
Setup → Foundational (spike gate) → US1 (MVP) → US2 → US3 → US4 → US5 → Polish
                                   └─ US2, US3, US4, US5 can also run in parallel after Foundational
```

### Within each story

- Tests first; see them fail; then implement.
- Engine (`packages/player_engine`) before the app wiring.
- Manual device check last.

## Parallel Examples

```text
# Foundational, while the spike (T010–T011) runs on devices:
T013 workout_test.dart   T014 validate_test.dart   T015 timeline_test.dart

# US2 content and checks together:
T036 bag_intervals.json   T037 angles_rhythm.json   T038 daily_technique_15.json   T039 samples_test.dart

# US3 tests together:
T044 speech_test.dart   T046 cues_test.dart
```

## Implementation Strategy

### MVP first

1. Phase 1 Setup.
2. Phase 2 Foundational. **Stop at the spike gate if it fails.**
3. Phase 3 US1. **Stop and validate**: train with the quick timer for a few days.

### Incremental delivery

4. US2 → run your real programs.
5. US3 → voice coach.
6. US4 → reliability for long sessions.
7. US5 → history for features 006 and 007.

Each story adds value and does not break the earlier ones. Build a TestFlight / APK release after
each story.
