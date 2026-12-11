# Tasks: Programs

**Input**: [plan.md](plan.md), [spec.md](spec.md), [research.md](research.md), [data-model.md](data-model.md), [contracts/program.schema.json](contracts/program.schema.json)

**Tests**: Required for business logic (constitution V). Write each test first and see it fail.

**Format**: `- [ ] T### [P] [US#] Description with path`. `[P]` = can run in parallel (different files).

## Phase 1: Setup

- [X] T001 [P] Register `assets/programs/` in `app/pubspec.yaml` and create `app/assets/programs/.gitkeep`

## Phase 2: Foundational (blocks all stories)

- [X] T002 Test then implement `Program`, `Week`, `Program.fromJson` and `validateProgram(Object?)` in `packages/player_engine/lib/src/program.dart`; export it; tests in `packages/player_engine/test/program_test.dart`. Rules: `version` = 1; `id`, `title`, `author` (`editorial|user|import|ai`), `description`, `level`, `goal`, `workouts`, `weeks` required; 1–16 weeks; each week has `focus` and exactly 7 `days` (workout id or null, at least one workout); every day id exists in `workouts`; map key = workout `id`; every workout passes `validate()`; unknown field is an error; errors carry JSON paths
- [X] T003 [P] Write `app/assets/programs/angles_rhythm.json`: 4 weeks, 3 workout days per week, week focus and 2–3 criteria; original content; workout ids start with the program id
- [X] T004 Add `enrollments` table (schema v5 migration) in `app/lib/db.dart` per data-model.md, with `setCurrent(programId)` (at most one current; the new one starts at week 0; the old row keeps its progress), `currentEnrollment()`, `saveEnrollment()`; tests in `app/test/db_test.dart`
- [X] T005 Implement `loadPrograms(AssetBundle)` in `app/lib/program_store.dart` (invalid file is skipped and logged); add `programs` to `AppServices`; load in `app/lib/main.dart`; test that every bundled program is valid in `app/test/program_store_test.dart`

## Phase 3: User Story 1 — Follow a program (P1) 🎯 MVP

**Goal**: Today shows the week, focus and today's workout; a saved session marks the day done.
**Independent test**: set "Angles and rhythm" as current; Today shows week 1; finish it; the day is done.

- [X] T006 [US1] Test then implement in `packages/player_engine/lib/src/schedule.dart`: `todayOf(week, weekday, done)` → workout id or rest; `missedDays(week, weekday, done)`; `markDone(week, done, workoutId)` → first not-done day with that id (no change for an extra session); tests in `test/schedule_test.dart`
- [X] T007 [US1] Call `markDone` when a session is saved in `app/lib/services.dart`; test in `app/test/enrollment_test.dart` (saved run marks the day; run ≤ 60 s does not)
- [X] T008 [US1] Add the Today card to `app/lib/screens/home_screen.dart`: week number, focus, today's workout with Start, or "Rest day"; done state; missed workout offered beside today's; no program → link to the catalog; strings in `app/lib/l10n/app_en.arb`
- [X] T009 [US1] Widget tests in `app/test/today_test.dart`: the four US1 acceptance scenarios (inject the weekday)

## Phase 4: User Story 2 — Browse the catalog (P1)

**Independent test**: filter by "advanced" and "bag"; only matching programs show.

- [X] T010 [US2] Test then implement `filterPrograms` (level, goal, style, equipment, session duration, sessions per week) in `packages/player_engine/lib/src/catalog.dart`
- [X] T011 [US2] `app/lib/screens/catalog_screen.dart`: programs and single workouts, filter chips; entry from `home_screen.dart`
- [X] T012 [US2] `app/lib/screens/program_screen.dart`: description, equipment, weeks with focus, days with workout names and durations, "Set as current"
- [X] T013 [P] [US2] Write `app/assets/programs/distance_jab.json` (same rules as T003)
- [X] T014 [P] [US2] Write `app/assets/programs/pressure_counter.json` (same rules as T003)
- [X] T015 [US2] Widget tests in `app/test/catalog_test.dart`

## Phase 5: User Story 3 — Week progression (P2)

**Independent test**: finish week 1, leave one criterion unchecked; the app offers to repeat.

- [X] T016 [US3] Test then implement `reviewWeek(week index, week count, criteria checked, choice)` in `schedule.dart`: all checked → next; repeat → same week, done cleared; continue anyway → next; after the last week → completed
- [X] T017 [US3] `app/lib/screens/week_review_screen.dart`: checklist, "Repeat week", "Continue anyway"; open from the Today card when all workout days are done or by "Finish week"
- [X] T018 [US3] Widget test in `app/test/week_review_test.dart`

## Phase 6: User Story 4 — Edit a workout (P2)

**Independent test**: copy "Bag intervals", change block 3 repeat 18 → 12, save, run; 12 repetitions.

- [ ] T019 [US4] Test then implement `user_workouts` table in `app/lib/db.dart` (save, list, delete; editing a preset stores a copy with a new id; presets cannot be deleted)
- [ ] T020 [US4] Test then implement draft operations (add, copy, delete, move up/down of blocks and segments) on the workout JSON map in `packages/player_engine/lib/src/draft.dart`
- [ ] T021 [US4] `app/lib/screens/editor_screen.dart`: workout and block level; live total time; errors from `validate()` shown at their field; save blocked while invalid
- [ ] T022 [US4] Segment editor in `app/lib/screens/segment_editor_screen.dart`: all schema fields (kind, duration, equipment, drill, cue mode, interval, timed cues, cue pool, partner, intensity, note, warning)
- [ ] T023 [US4] Combination picker (tokens from the library by category, spoken text preview) in `app/lib/screens/combo_picker.dart`
- [ ] T024 [US4] "Copy and edit" on the workout detail and "My workouts" in `app/lib/screens/workouts_screen.dart`
- [ ] T025 [US4] Widget tests in `app/test/editor_test.dart`

## Phase 7: User Story 5 — First-run setup (P3)

**Independent test**: fresh install, answer; a suggestion matches level and equipment.

- [X] T026 [US5] Test then implement `suggestPrograms(profile, programs)` in `schedule.dart` (research R7, up to 3)
- [X] T027 [US5] Settings keys `level`, `equipment`, `sessions_per_week`, `style`, `setup_done` in `app/lib/db.dart` with tests
- [X] T028 [US5] `app/lib/screens/setup_screen.dart` (skippable) on first start; edit from `settings_screen.dart`
- [X] T029 [US5] Widget test in `app/test/setup_test.dart`

## Phase 8: Polish

- [ ] T030 Update `README.md`; run all analyzers and tests
- [ ] T031 Run [quickstart.md](quickstart.md) manual steps on a phone (needs the developer's phone)
- [ ] T032 Coach review of the three programs

## Dependencies

- Phase 1–2 → US1 → US2, US3. US4 needs only Phase 2 and can run in parallel. US5 needs US2 content (T013, T014).
- Parallel: T003, T013, T014 (content); US4 (T019–T023) beside US1–US3 if `db.dart` edits are done one at a time.

## Strategy

MVP = Phases 1–3: one program and the Today card. Then catalog, progression, editor, setup.
