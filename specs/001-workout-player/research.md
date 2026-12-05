# Research: Workout Player

**Feature**: 001-workout-player | **Date**: 2026-12-05

Each item has a decision, a rationale and the alternatives. Items marked **SPIKE** need a
proof on a real device before the dependent tasks start.

## R1. Timer accuracy

- **Decision**: The engine computes the position from elapsed time on a monotonic clock
  (`Stopwatch`). It does not add up timer ticks. A pause stores the elapsed time and the
  resume continues from it. The UI polls the engine every 50 ms.
- **Rationale**: A tick counter drifts and loses time when the OS delays callbacks. A pure
  function `position(elapsed)` has zero accumulated drift (SC-001) and makes resume simple.
- **Alternatives**: `Timer.periodic` counter (drifts); native timer per platform (more code,
  two implementations).

## R2. Background execution on iOS — **SPIKE**

- **Decision**: Declare the `audio` background mode. During a workout, play a silent audio
  loop through the audio session, with the category `playback` and the option
  `mixWithOthers`. The Dart isolate then stays alive and the engine loop continues.
- **Rationale**: iOS suspends an app that does not play audio. The `audio_service`
  documentation recommends a silent track instead of an idle timer. A workout timer with
  voice cues is a legitimate audio use.
- **Alternatives**: local notifications scheduled at phase times (no voice cues, no random
  calls, cannot adapt to pause); Live Activity only (shows status but runs no code).
- **Spike exit criteria**: a 2-hour workout runs with the screen locked and music from
  another app. No signal is late by more than 100 ms. Battery use is less than 10% per hour.

## R3. Ducking other audio only during cues — **SPIKE**

- **Decision**: The audio session stays in `playback` + `mixWithOthers` for the silent loop.
  Before a cue, the app switches the session options to `duckOthers`. After the cue ends, it
  switches back to `mixWithOthers`. On Android, the app requests transient audio focus with
  "may duck" for each cue and releases it after the cue.
- **Rationale**: if `duckOthers` stays on, the music stays quiet for the whole workout,
  because the silent loop keeps the session active.
- **Alternatives**: no ducking (cues can be lost under loud music); always ducked (bad user
  experience).
- **Spike exit criteria**: on both platforms the music volume goes down for each cue and
  returns within 1 s. The music never stops.

## R4. Audio packages

- **Decision**:
  - `audio_session` for the session category, ducking and interruptions;
  - `just_audio` for the silent loop and the short signal sounds;
  - `flutter_tts` for voice;
  - `audio_service` for the Android foreground service and the lock screen / notification
    status on both platforms.
- **Rationale**: these packages share one audio session and are the common, maintained Flutter
  stack for background audio. A HIIT timer package uses the same approach.
- **Alternatives**: `audioplayers` (weaker session control); custom platform channels
  (more code). Check the current pub.dev changelogs when tasks start.

## R5. Lock screen status (FR-021)

- **Decision**: Use the `audio_service` media item. Title = phase and block ("WORK · Bag ·
  hooks + uppercuts"). Duration and position = the current segment. Android shows it in the
  foreground service notification. iOS shows it in Now Playing.
- **Rationale**: it comes free with R2/R4.
- **Alternatives**: iOS Live Activity (better look, needs a native widget extension; later).

## R6. Phone call interruption (FR-022)

- **Decision**: Listen to `audio_session` interruption events. On an interruption start, pause
  the workout. Do not auto-resume after the interruption ends. The user taps Resume.
- **Rationale**: after a call the user is often not ready to train at once.

## R7. Resume after an unexpected close (FR-023)

- **Decision**: Every 5 s and on each segment change, store a run snapshot in the local DB:
  workout copy, segment index, elapsed time, completed and skipped segments. On app start, if
  a snapshot exists and is less than 12 hours old, offer to resume at the start of that
  segment.
- **Rationale**: segment start is a clear and safe point. 12 hours stops stale offers.

## R8. Voice text

- **Decision**: Device TTS through `flutter_tts`, with the language from the app locale. The
  engine produces the final text from token phrases and the stance. Preload the TTS engine
  before the workout starts.
- **Rationale**: no recorded assets needed in Phase 0 (spec assumption).
- **Alternatives**: recorded human voice files per token (better quality; later).

## R9. Cue scheduling

- **Decision**: At the start of a work segment, the engine builds the full cue list for the
  segment with a seeded random generator. Rules:
  1. timed cues at their `at_s`;
  2. random calls with gaps in `cue_every_s`;
  3. no call starts in the last 2 s of the segment;
  4. a call that comes less than 1.5 s before or after a timed cue or a phase signal is
     dropped (FR-015, US3 scenario 5).
- **Rationale**: a precomputed list is a pure function. It is easy to test with a fixed seed
  and it survives pause and resume.

## R10. Local storage

- **Decision**: `drift` (SQLite). Tables: `sessions`, `run_snapshot` (one row),
  `settings` (key-value). Workouts in this feature are bundled JSON assets.
- **Rationale**: drift is the decided stack for the whole app (constitution). A key-value
  table avoids a second storage dependency.

## R11. State management and navigation

- **Decision**: `ChangeNotifier` / `ValueNotifier` and `Navigator` with plain routes.
- **Rationale**: the feature has 5 screens and one stateful object (the player controller).
  A state management framework adds no value now (constitution VIII).

## R12. Accidental touches (FR-024) and screen on (FR-025)

- **Decision**: During a workout, the screen is locked by default. A 1 s long press on the
  lock icon unlocks the controls for 5 s. `wakelock_plus` keeps the screen on when the
  setting is on.

## R13. Localization (FR-018)

- **Decision**: `flutter_localizations` and `gen-l10n` with ARB files. Only `app_en.arb` in this
  feature. Token phrases stay in the engine vocabulary with an `en` map. Other locales come
  later.

## R14. Movement vocabulary

- **Decision**: The engine holds the vocabulary as a Dart constant list (id, category,
  display name, spoken phrase with `{lead}` / `{rear}`). `docs/seed/tokens.yaml` is the
  source draft. Feature 002 moves the rich library content to assets.
- **Rationale**: the engine stays pure Dart with no asset loading.

## Sources

- audio_service: https://pub.dev/packages/audio_service
- audio_session: https://pub.dev/packages/audio_session
- Apple forum, background audio with ducking: https://developer.apple.com/forums/thread/774915
- background_hiit_timer changelog: https://pub.dev/packages/background_hiit_timer/changelog
