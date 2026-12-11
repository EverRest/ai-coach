# Research: Movement Library

**Feature**: 002-movement-library | **Date**: 2026-12-07

## R1. Authoring format

- **Decision**: One YAML file per category in `content/library/`. A build step compiles them
  to one JSON asset.
- **Rationale**: Text is long (steps, mistakes). YAML is easy to write and review in diffs. The
  app reads one JSON file and needs no YAML parser. `yaml` is a dependency of the tool only.
- **Alternatives**: JSON by hand (quoting hurts long text); Markdown with front matter
  (needs a custom parser, more code); a database or CMS (violates VIII).

## R2. Where the logic lives

- **Decision**: New pure Dart package `packages/movement_library`.
- **Rationale**: The check, the train builder and the search are business logic and must be
  TDD (V) and Flutter-free (VI). The CLI tools share the same code as the app.
- **Alternatives**: put it in `player_engine` (mixes player and content concerns); put it in
  `app/` (needs Flutter to test, no CLI).

## R3. Side resolution

- **Decision**: Reuse the `{lead}`/`{rear}` replacement from `speech.dart`. Extract it as a
  public `resolveSides(text, stance)` in the engine. Use it for all item text.
- **Rationale**: One implementation, one rule (constitution III).
- **Alternatives**: a second resolver in the library package (duplicates the rule).

## R4. Clips: bundle or download

- **Decision**: Bundle in Phase 0. H.264, 360p, muted, 5–10 s, ≤ 400 KB. Orthodox only.
  Mirror in the UI with `Transform.flip` for southpaw.
- **Rationale**: One user, sideloaded app, offline-first. No server exists before 004.
  About 70 items × 2 angles × 400 KB ≈ 56 MB worst case; acceptable for a personal build.
- **Alternatives**: download once and cache (needs server and cache logic); record a second
  southpaw clip (doubles the work; mirroring is lossless for symmetric moves).
- **Revisit**: before any store release.

## R5. Video playback

- **Decision**: `video_player`. `setLooping(true)`, `setVolume(0)`,
  `setPlaybackSpeed(0.5)` for slow motion. Any init error shows text only and logs.
- **Rationale**: Official package, no extra native setup beyond defaults. Muted playback does
  not touch the audio session that 001 configured (no interruption of the workout music).
- **Risk**: on iOS a video can still activate the audio session. Check on device
  (quickstart step 6). Fallback: `VideoPlayerOptions(mixWithOthers: true)`.

## R6. Mastery storage

- **Decision**: Drift table `mastery(token pk, status, changed_at)`. Schema v4 with
  `createTable` in `onUpgrade`.
- **Rationale**: Same pattern as `sessions` and `saved_runs`. Part of the later backup (004).
- **Alternatives**: key-value in `settings` (no query for counts per category).

## R7. Search

- **Decision**: In-memory, case-insensitive substring match on name and aliases.
- **Rationale**: About 85 items. A search index is not needed.
- **Alternatives**: SQLite FTS (over-built for this size).

## R8. "Train this" shape

- **Decision**: `trainWorkout(item, library)` builds a `Workout` with one block:
  3 rounds × 120 s work, 30 s rest. Each round is one segment with `cue_every_s`:
  - Round 1, slow: `drill.punches = [token]`, `cue_every_s` [8, 12], note "slow, focus on form".
  - Round 2, combinations: `cue_pool.combos` = related combos of the item. No related combos →
    the token alone (spec US3 scenario 2).
  - Round 3, free: `drill.punches = [token]`, `cue_every_s` [15, 25], no calls of other moves.
  Then run `validate()`. A failure is a bug and throws in tests.
- **Rationale**: Reuses the engine cue builder. No new segment kinds.
- **Note**: all items use `drill.combos` (a single token is a valid combo). No `exercise` or
  `cue_pool` is needed. Titles are parameters, so the app localizes them.

## R9. Content check rules

- Each non-rhythm vocabulary token has an item (FR-001, SC-001).
- Each item token exists in the vocabulary (combination items are exempt).
- Each item has ≥ 2 mistakes (SC-001) and ≥ 1 step.
- Each `related` combo and `variants` token resolves.
- Each declared clip file exists.
- Placeholders are only `{lead}` and `{rear}`.
- Output: one line per problem with file and item id. Exit code 1 on any problem.

## R10. Linking chips

- **Decision**: One `TokenChip(tokenId)` widget. It looks up the library; no item → plain
  chip (edge case). Replace the plain `Chip` use in `player_screen.dart` and the workout
  detail. In the player, chips are tappable only while paused.
