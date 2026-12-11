# Tasks: Movement Library

**Input**: [plan.md](plan.md), [spec.md](spec.md), [research.md](research.md), [data-model.md](data-model.md), [contracts/library-item.schema.json](contracts/library-item.schema.json)

**Tests**: Required for business logic (constitution V). Write each test first and see it fail.

**Format**: `- [ ] T### [P] [US#] Description with path`. `[P]` = can run in parallel (different files).

## Phase 1: Setup

- [X] T001 Create pure Dart package `packages/movement_library` (`pubspec.yaml` with path dependency on `../player_engine` and `yaml`; `lib/movement_library.dart`; `analysis_options.yaml` like the engine)
- [X] T002 [P] Add `content/library/` and `content/clips/` folders with a `.gitkeep`, and add the package to the README command list in `README.md`

## Phase 2: Foundational (blocks all stories)

- [X] T003 Test then implement: extract `resolveSides(String text, Stance stance)` as public API in `packages/player_engine/lib/src/speech.dart`; reuse it in `speakToken`; test in `packages/player_engine/test/speech_test.dart` (orthodox: lead→left; southpaw: lead→right; text with no placeholder unchanged)
- [X] T004 [P] Test then implement `LibraryItem.fromJson` in `packages/movement_library/lib/src/item.dart`: required `token, category, name, summary, steps` (steps ≥ 1); optional fields per data-model.md; unknown field is an error; category is one of the 7 enum values; test in `test/item_test.dart`
- [X] T005 Test then implement `Library` in `packages/movement_library/lib/src/library.dart`: `Library.fromJson({version:1, locale, items})`, `byToken`, `byCategory`, duplicate token is an error; test in `test/library_test.dart`
- [X] T006 Export public API in `packages/movement_library/lib/movement_library.dart`
- [X] T007 Test then implement the build step `packages/movement_library/bin/build.dart`: read `content/library/*.yaml`, write `app/assets/library/library.json` (`{"version":1,"locale":"en","items":[...]}`), copy clips found as `content/clips/<token>_<angle>.mp4` to `app/assets/clips/` and link them (flat names: Flutter asset folders are not recursive); test with a temp dir in `test/build_test.dart`
- [X] T008 Add Drift table `Mastery` (`token` text PK, `status` text, `changed_at` datetime) and schema v4 migration (`if (from < 4) await m.createTable(mastery)`) in `app/lib/db.dart`; run `dart run build_runner build`; test migration from v3 in `app/test/db_test.dart`
- [X] T009 Register the asset folders `assets/library/` and `assets/clips/` in `app/pubspec.yaml`; add `packages/movement_library` as path dependency
- [X] T010 Implement `LibraryStore` in `app/lib/library_store.dart` (loads `assets/library/library.json` once at start, exposes `Library`); wire it into `AppServices` in `app/lib/services.dart` and `app/lib/main.dart`; test with a fake asset bundle in `app/test/library_store_test.dart`

**Checkpoint**: package builds, DB migrates, app can load a library.

## Phase 3: User Story 1 — Learn a move (P1) 🎯 MVP

**Goal**: browse categories and read an item, offline, stance-resolved, with optional clip.
**Independent test**: open "Lead-foot pivot 45°" in airplane mode; all text sections show; a southpaw stance flips the side words.

- [X] T011 [P] [US1] Write seed content for category `punches` in `content/library/punches.yaml` (all tokens from `docs/seed/tokens.yaml` `punches`; each: summary, steps, feel, ≥ 2 mistakes, nuances, self_check, safety; original wording, STE-like short sentences, `{lead}`/`{rear}` placeholders; mark review status in a YAML comment)
- [X] T012 [P] [US1] Write seed content for `pivots_shifts` in `content/library/pivots_shifts.yaml` (same rules)
- [X] T013 [US1] Add library strings (Library, categories, section titles, mastery labels, Train this, Search, no results) to `app/lib/l10n/app_en.arb`; regenerate with `flutter gen-l10n`
- [X] T014 [US1] Implement `LibraryScreen` (category list with item counts) in `app/lib/screens/library_screen.dart`; add a Library entry on `app/lib/screens/home_screen.dart`
- [X] T015 [US1] Implement `CategoryScreen` (list: name + summary) in `app/lib/screens/category_screen.dart`
- [X] T016 [US1] Implement `ItemScreen` in `app/lib/screens/item_screen.dart`: numbered steps; sections feel, mistakes, nuances, self-check, safety, variants, related shown only when non-empty; all text through `resolveSides` with the current stance; updates when stance changes
- [X] T017 [US1] Implement `ClipView` in `app/lib/clip_view.dart` with `video_player`: loop, volume 0, 0.5× toggle, `Transform.flip` for southpaw, front/side switch; any init error → text only, log error; show nothing when the item has no clip (add `video_player` to `app/pubspec.yaml`)
- [X] T018 [P] [US1] Widget tests in `app/test/library_screens_test.dart`: category list, item with no clip shows no media area, southpaw text uses "right" for lead
- [X] T019 [P] [US1] Write seed content for `stance`, `defense`, `footwork`, `feints` in `content/library/{stance,defense,footwork,feints}.yaml` (all non-rhythm tokens; same rules as T011)

**Checkpoint**: US1 works with text only.

## Phase 4: User Story 2 — Find a move from anywhere (P1)

**Goal**: token chips link to items; search by name and alias.
**Independent test**: tap "pivot" in a combination chip → pivot item opens; type "slip" → slip items show.

- [X] T020 [US2] Test then implement `Library.search(String q)` in `packages/movement_library/lib/src/library.dart`: case-insensitive substring on name and aliases; empty query → empty list; test in `test/search_test.dart`
- [X] T021 [US2] Implement `TokenChip(tokenId)` in `app/lib/token_chip.dart`: item found → tappable, opens `ItemScreen`; not found or rhythm token → plain non-link chip
- [X] T022 [US2] Replace plain `Chip` for drill labels with `TokenChip` in the workout detail (`app/lib/screens/workouts_screen.dart`) and in `app/lib/screens/player_screen.dart` (tappable only while paused); adjust `drillLabels` in `app/lib/format.dart` to return token ids with labels
- [X] T023 [US2] Add search field to `app/lib/screens/library_screen.dart` with live results
- [X] T024 [P] [US2] Widget tests in `app/test/token_chip_test.dart`: chip with item opens it; unknown token not tappable; paused player chip tappable, running chip not

## Phase 5: User Story 3 — Train this move (P2)

**Goal**: one tap from item to a valid 3-round workout in the player.
**Independent test**: "Train this" on "Jab" shows a valid 3 × 2 min workout and runs it.

- [X] T025 [US3] Test first in `packages/movement_library/test/train_test.dart`: for **every** real item in the seed content, `trainWorkout(item, library)` passes `validate()` with no errors; 3 blocks-worth of rounds × 120 s work, 30 s rest; item with no related combos → round 2 calls the move alone
- [X] T026 [US3] Implement `trainWorkout` in `packages/movement_library/lib/src/train.dart` per research R8 and the "Train mapping" table in data-model.md
- [X] T027 [US3] Add "Train this" button to `app/lib/screens/item_screen.dart`: build workout → open existing workout detail → start via `AppServices.run`
- [X] T028 [P] [US3] Widget test in `app/test/train_this_test.dart`: tap on Jab opens the detail with 3 rounds

## Phase 6: User Story 4 — Track mastery (P2)

**Goal**: per-item status and per-category mastered count, stored on device.
**Independent test**: mark "Pivot 45°" stable → list shows it; restart keeps it.

- [X] T029 [US4] Test then implement in `app/lib/db.dart`: `setMastery(token, status?)` (null clears the row; status must be `learning|stable|mastered`, else `ArgumentError`), `allMastery()`; tests in `app/test/db_test.dart`
- [X] T030 [US4] Add status control (learning / stable / mastered / clear) to `app/lib/screens/item_screen.dart`
- [X] T031 [US4] Show status icon in `app/lib/screens/category_screen.dart` and "N / M mastered" in the category header and `library_screen.dart`
- [X] T032 [P] [US4] Widget test in `app/test/mastery_test.dart`: set stable → list and count update

## Phase 7: User Story 5 — Content pipeline (P3)

**Goal**: the developer finds broken content and missing clips by command.
**Independent test**: delete a declared clip file → `check` names it and exits 1.

- [X] T033 [US5] Test first in `packages/movement_library/test/check_test.dart`: one case per rule in research R9 (missing item for a vocabulary token; unknown item token; < 2 mistakes; < 1 step; unknown variant or related; missing clip file; placeholder other than `{lead}`/`{rear}`); a clean library returns no problems; combination items are exempt from the vocabulary rule
- [X] T034 [US5] Implement `check(library, vocabulary, clipExists)` in `packages/movement_library/lib/src/check.dart`
- [X] T035 [US5] Implement CLI `packages/movement_library/bin/check.dart`: one line per problem (`file: item: message`), exit 1 on any
- [X] T036 [US5] Test first then implement `shotList(library)` in `packages/movement_library/lib/src/shots.dart` (`token, name, angles missing, length_s "5-10"`) with `test/shots_test.dart`
- [X] T037 [US5] Implement CLI `packages/movement_library/bin/shots.dart` (one line per entry)

## Phase 8: Polish

- [X] T038 Write `content/library/combinations.yaml`: about 15 common combinations (`token` like `1-2-3`, `tokens` list, steps, mistakes); `related` links from move items to them
- [X] T039 Run `dart run bin/check.dart` until it passes for all categories (SC-001, SC-005)
- [X] T040 [P] Add package test and check commands to `README.md`
- [X] T041 Run `dart analyze` (package, engine), `flutter analyze`, all tests; fix findings
- [X] T042 Check SC-003 (item opens < 300 ms) with a profile run or a widget timing test (widget test checks the median only; measure SC-003 on a device in T043)
- [ ] T043 Device check: run [quickstart.md](quickstart.md) manual steps on one iPhone and one Android phone (needs the developer's phones)
- [ ] T044 Send items to a boxing coach for review (SC-004); record changes in `content/library/REVIEW.md`

## Dependencies

- Phase 1 → Phase 2 → stories. T003–T010 block all stories.
- US1 is the MVP. US2 needs US1 screens. US3 needs US1 `ItemScreen` and T025/T026 needs seed content from T011–T012, T019. US4 needs US1 screens and T008. US5 needs T005 only and can run in parallel with US1–US4.
- T038 needs T011–T019 (related links). T039 needs all content.

## Parallel examples

- After Phase 2: T011, T012, T019 (content) and T033–T037 (US5) in parallel.
- Within US1: T018 with T017.

## Implementation strategy

1. MVP = Phases 1–3: text-only library for punches and pivots.
2. Add US2 (links, search), then US3 and US4.
3. US5 tools early if content grows fast; they guard SC-001 and SC-005.
4. Clips come later by dropping files into `content/clips/<token>/` and running `build` (no code change).
