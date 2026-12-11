# Implementation Plan: Movement Library

**Branch**: `002-movement-library` | **Date**: 2026-12-07 | **Spec**: [spec.md](spec.md)

## Summary

Add a bundled, offline library of about 70 movement items to the app. Authors write items as
YAML files. A pure Dart package validates them and compiles them to one JSON asset. The app
reads the asset, resolves `{lead}` and `{rear}` from the stance, links token chips to items,
plays optional clips (looped, 0.5×, mirrored for southpaw), stores mastery in SQLite and
builds a "Train this" workout in the feature 001 schema.

## Technical Context

**Language/Version**: Dart 3.13 / Flutter 3.47

**Primary Dependencies**: new: `video_player` (app), `yaml` (content package only). Reused:
`player_engine`, `drift`.

**Storage**: bundled `app/assets/library/library.json`; drift table `mastery` (schema v4).

**Testing**: `dart test` for the content package (TDD: item model, check, shot list, train
builder, search). `flutter test` for the mastery DB and widget smoke tests. Manual device
check for video in [quickstart.md](quickstart.md).

**Target Platform**: iOS 16+ / Android 8.0+ (same as 001).

**Performance Goals**: item opens in < 300 ms (SC-003). The library JSON loads once at start
and stays in memory (about 70 items, < 300 KB).

**Constraints**: offline; text bundled; clips optional; no item may block on a missing clip.

**Scale/Scope**: 1 user; about 70 items + about 15 combination items; 3 new screens
(categories, category list, item) + search.

## Constitution Check

| Principle | Status | Evidence |
|---|---|---|
| I. Offline-first | PASS | Text and clips are bundled. Mastery is in local SQLite. |
| II. One workout schema | PASS | "Train this" emits a feature 001 `Workout` and runs `validate()`. |
| III. One vocabulary | PASS | Item `token` must exist in the engine vocabulary. The check enforces it both ways. |
| IV. AI measured facts | N/A | No AI at runtime. AI only helps the author to draft text (reviewed). |
| V. Test-first | PASS | Check, train builder, search and side resolver are TDD. |
| VI. Framework-independent core | PASS | `packages/movement_library` is pure Dart. |
| VII. Privacy | PASS | No data leaves the device. |
| VIII. Solo-dev simplicity | PASS | No CMS, no remote content, no state framework. |
| IX. Localization-ready | PASS | Content is keyed by locale (`en` now). UI text in ARB. |
| X. Original content | PASS | Author rewrites in own words. Books are reference only (FR-015). |

**Post-design re-check**: PASS. Complexity Tracking is empty.

## Project Structure

```text
specs/002-movement-library/   plan.md research.md data-model.md quickstart.md contracts/

content/library/                       # authored YAML, one file per category
├── stance.yaml  punches.yaml  defense.yaml  footwork.yaml
├── pivots_shifts.yaml  feints.yaml  combinations.yaml
content/clips/<token>/{front,side}.mp4 # optional, orthodox, muted

packages/movement_library/             # pure Dart
├── lib/
│   ├── movement_library.dart
│   └── src/
│       ├── item.dart        # LibraryItem model, fromJson (strict)
│       ├── library.dart     # Library: byToken, byCategory, search()
│       ├── check.dart       # content check → list of problems
│       ├── train.dart       # trainWorkout(item, library) → Workout
│       └── shots.dart       # shot list for items with no clip
├── bin/
│   ├── build.dart           # YAML → app/assets/library/library.json
│   ├── check.dart           # exit 1 on any problem
│   └── shots.dart           # print shot list
└── test/                    # one file per src file

app/
├── assets/library/library.json            # generated, committed
├── assets/clips/                          # copied by build.dart
└── lib/
    ├── library_store.dart   # loads asset, exposes Library
    ├── token_chip.dart      # tappable chip → item screen
    ├── db.dart              # + Mastery table, schema v4
    └── screens/
        ├── library_screen.dart   # categories + search + counts
        ├── category_screen.dart  # items list with mastery
        └── item_screen.dart      # sections, clip, mastery, Train this
```

**Structure Decision**: a second pure Dart package beside `player_engine`. It depends on the
engine (vocabulary, `Workout`, `validate`, side resolver). The reverse dependency never
exists. The app imports both.

## Implementation Order

1. **Content package, TDD**: item model → library + search → check → train builder → shots.
2. **Seed content**: all `punches` and `pivots_shifts` first (the developer's current focus),
   then the other categories. `check` must pass before each commit.
3. **App data**: `Mastery` table + migration v4, `LibraryStore`, stance-resolved item text.
4. **Screens**: library home + category list + item screen (text only), mastery control.
5. **Links**: `TokenChip` in workout detail, combination chips and the paused player.
6. **Train this**: button → `trainWorkout` → existing workout detail → player.
7. **Clips**: `video_player` loop, 0.5×, mirror; fall back to text on any error.
8. **Device check**: [quickstart.md](quickstart.md).

## Risks

| Risk | Impact | Mitigation |
|---|---|---|
| Content volume (about 85 items) | schedule | Ship by category. The check allows partial `summary + steps` items (FR-003). |
| Content quality (invented technique) | trust | Coach review (SC-004). Mark items `reviewed: false` until reviewed; show no badge, track in the check report. |
| Bundled clips make the app large | size | 360p, muted, ≤ 400 KB each; limit is a build warning. Revisit with download-and-cache before a store release. |
| `video_player` loop gaps | UX | Accept for Phase 0; fall back to text on init error. |

## Complexity Tracking

No violations.
