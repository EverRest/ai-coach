# Implementation Plan: Programs

**Branch**: `003-programs` | **Date**: 2026-12-11 | **Spec**: [spec.md](spec.md)

## Summary

Bundle three 4-week archetype programs. The home screen becomes "Today": it shows the current
week, its focus and today's workout. A saved session marks the day as done. At the end of a
week the user checks the advance criteria and moves on or repeats. A catalog with filters, a
workout editor and a first-run setup complete the feature.

## Technical Context

**Language/Version**: Dart 3.13 / Flutter 3.47

**Primary Dependencies**: none new. Reused: `player_engine`, `movement_library`, `drift`.

**Storage**: bundled `app/assets/programs/*.json`; drift tables `user_workouts` and
`enrollments` (schema v5); setup answers in the `settings` table.

**Testing**: `dart test` (TDD: program parse and validate, schedule, progression, filter,
suggestion, draft editing); `flutter test` (DB, screens).

**Target Platform**: iOS 16+ / Android 8.0+.

**Performance Goals**: start today's workout in 2 taps or fewer (SC-001).

**Constraints**: offline; presets are read-only; no invalid workout reaches the player (SC-004).

**Scale/Scope**: 1 user; 3 programs; about 4 new screens (catalog, program, editor, setup) and
a changed home screen.

## Constitution Check

| Principle | Status | Evidence |
|---|---|---|
| I. Offline-first | PASS | Bundled programs, local tables. |
| II. One workout schema | PASS | Programs embed feature 001 workouts. The editor edits that JSON and uses `validate()`. |
| III. One vocabulary | PASS | The editor picks tokens from the library. |
| IV. AI measured facts | N/A | No AI at runtime. |
| V. Test-first | PASS | Program logic is TDD. |
| VI. Framework-independent core | PASS | Program logic lives in `player_engine`, no Flutter. |
| VII. Privacy | PASS | No data leaves the device. |
| VIII. Solo-dev simplicity | PASS | No new package or dependency. The editor edits the JSON map. |
| IX. Localization-ready | PASS | UI text in ARB. Program text is `en` content. |
| X. Original content | PASS | Style archetypes, no real athlete names (FR-007). |

**Post-design re-check**: PASS. Complexity Tracking is empty.

## Project Structure

```text
packages/player_engine/lib/src/
├── program.dart        # Program/Week models, validateProgram()
└── schedule.dart       # today(), missed days, week completion, advance, filter, suggest

app/
├── assets/programs/    # distance_jab.json, pressure_counter.json, angles_rhythm.json
└── lib/
    ├── db.dart         # + user_workouts, enrollments (schema v5), setup answers
    ├── program_store.dart
    └── screens/
        ├── home_screen.dart       # + Today card
        ├── catalog_screen.dart    # programs and workouts, filters
        ├── program_screen.dart    # weeks, days, set as current
        ├── week_review_screen.dart
        ├── editor_screen.dart
        └── setup_screen.dart
```

**Structure Decision**: no new package. Programs are part of the workout domain.

## Implementation Order

1. Program model, validation and schema (TDD).
2. Content: one program ("Angles and rhythm"), then the other two.
3. DB v5, enrollment and done days (US1).
4. Today card and week schedule (US1) — **MVP**.
5. Catalog and program page (US2).
6. Week review and progression (US3).
7. Editor (US4).
8. First-run setup (US5).

## Risks

| Risk | Impact | Mitigation |
|---|---|---|
| The editor grows large | schedule | One screen per level (workout, block, segment). No drag and drop: move up and down buttons. |
| Program content quality | trust | AI draft, coach review, same as feature 002. |
| User programs have no source yet | FR-014/015 partly unused | 003 stores user workouts only. User programs arrive with import (004). |

## Complexity Tracking

No violations.
