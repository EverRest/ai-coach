# Quickstart: Workout Player validation

**Feature**: 001-workout-player

## Prerequisites

- Flutter 3.47+, Xcode (iOS), Android SDK (API 26+).
- One real iPhone and one real Android phone. Simulators do not prove background audio.
- A music app with a playlist on each phone.

## Automated checks

```bash
cd packages/player_engine && dart test        # engine: validate, timeline, cues, speech, player
cd app && flutter test                         # controller, DB, session save rule
```

Expected: all tests pass.

## Run

```bash
cd app && flutter run -d <device-id> --release
```

Use a release build for timing and background checks.

## Device checklist

Run each scenario on both phones. Record pass or fail with the phone model.

| # | Scenario | Steps | Expected |
|---|---|---|---|
| Q1 | Quick timer | Home → Quick timer → "3 × 3 min" → Start | prep, 3 × 180 s work, 2 × 60 s rest, finish signal (US1-1) |
| Q2 | Locked screen + music | Start music. Start "12 × 3 min". Lock the screen for 3 rounds | all signals on time; music ducks and returns; music never stops (US1-3, US1-4) |
| Q3 | Lock screen status | During Q2, look at the lock screen | phase and remaining time show (FR-021) |
| Q4 | Intervals | Run "Bag intervals" block 3 | counter "n / 18", 18 work + 18 rest, no rest after the last (US2-1, US2-2) |
| Q5 | Voice calls | Run a segment with 4 combos and 4–7 s | calls only from the set; no call in the last 2 s (US3-1, FR-015) |
| Q6 | Southpaw | Settings → southpaw. Run a segment with `3` | app says "right hook" (US3-3) |
| Q7 | Phone call | Call the phone during a work segment | player pauses; no auto-resume (US4-1) |
| Q8 | App killed | Force-close during a workout. Open the app | resume offer; resume at segment start in < 10 s (US4-2, SC-006) |
| Q9 | Accidental touch | Touch the screen during a workout | nothing happens; 1 s long press unlocks (US4-4) |
| Q10 | Summary | Finish a workout; enter effort 7 and 2 ratings | session in history with the values (US5) |
| Q11 | Short run | Start and stop after 30 s | no session saved (FR-026) |
| Q12 | Drift | Run a 2-hour workout, screen locked; compare the finish time with a stopwatch | difference < 0.5 s (SC-001) |
| Q13 | Battery | Note the battery % before and after Q12 | < 10% per hour |

## Exit criteria

- All automated tests pass.
- Q1–Q13 pass on both phones.
- The developer completes 10 real sessions with no lost session (SC-004).

References: [data-model.md](data-model.md), [contracts/workout.schema.json](contracts/workout.schema.json),
[research.md](research.md).
