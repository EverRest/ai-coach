# Quickstart: Movement Library

Run from the repo root.

## Automated

1. `cd packages/movement_library && dart test` — all tests pass.
2. `dart run bin/check.dart` — prints no problem, exit code 0. Delete one clip file the
   items declare: the check names it and exits 1 (US5).
3. `dart run bin/shots.dart` — one line per item with no clip.
4. `dart run bin/build.dart` — writes `app/assets/library/library.json`.
5. `cd app && flutter test` — mastery DB and library widget tests pass.

## Manual (device, offline — airplane mode)

1. Home → Library → "Pivots and shifts" → "Lead-foot pivot 45°": all sections show (US1).
2. Settings → Southpaw: text says "right" for lead; the clip (if any) is mirrored.
3. Open an item with no clip: no empty media area, no error.
4. Search "slip": all slip items show (US2). Tap a chip in a workout detail: item opens.
5. "Train this" on "Jab": a 3 × 2 min workout shows, then runs in the player with voice
   calls (US3).
6. Start a workout with music, open an item with a clip in another run: music keeps playing
   (R5 risk check on iOS).
7. Mark "Pivot 45°" stable: list and category count update (US4). Restart the app: kept.
8. Item opens in less than 300 ms (SC-003).
