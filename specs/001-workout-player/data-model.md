# Data Model: Workout Player

**Feature**: 001-workout-player | **Date**: 2026-12-05

The JSON format of a workout is the contract in
[contracts/workout.schema.json](contracts/workout.schema.json). This file describes the
entities, the rules and the derived structures.

## Workout (document, schema version 1)

| Field | Type | Rule |
|---|---|---|
| `version` | int | MUST be `1` |
| `id` | string | unique; bundled samples use a slug |
| `title` | string | 1–120 chars |
| `level` | enum | `beginner`, `intermediate`, `advanced` |
| `style_tags` | string[] | optional |
| `equipment` | enum[] | derived if missing: union of segment equipment |
| `tips` | string[] | optional, shown before start |
| `self_rating_criteria` | string[] | optional, 0–8 items, used in the summary |
| `blocks` | Block[] | 1 or more |

## Block

| Field | Type | Rule |
|---|---|---|
| `title` | string | 1–120 chars |
| `repeat` | int | default 1; 1–100 |
| `rest_between_s` | int | optional; 1–600; inserted between repetitions, not after the last |
| `segments` | Segment[] | 1 or more |

## Segment

| Field | Type | Rule |
|---|---|---|
| `kind` | enum | `prep`, `work`, `rest` |
| `duration_s` | int | 1–7200 |
| `equipment` | enum | `shadow`, `bag`, `pads`, `rope`, `none`; work only |
| `drill` | object | one of `{punches: token[]}`, `{combos: combo[]}`, `{exercise: token}`; work only |
| `cues` | enum | `voice`, `beeps`, `silent`; default `beeps` |
| `cue_every_s` | [int, int] | min ≥ 2, max ≥ min; needs `cues = voice` |
| `cue_script` | {at_s, say}[] | `0 < at_s < duration_s`; ascending `at_s` |
| `cue_pool` | {combos?, directions?, rhythm?} | items are combos or tokens |
| `partner` | bool | default false |
| `intensity` | [num, num] | 0–1, min ≤ max |
| `note` | string | optional, shown on screen |
| `warning_s` | int | default 10; 0 = off; less than `duration_s` |

**Call source rule**: random calls come from `cue_pool` if present, else from `drill.combos`,
else from `drill.punches` (single tokens). If no source exists, the segment has no random
calls.

## Movement token and combination

- **Token**: `{ id, category, name, say }`. `say` may hold `{lead}` / `{rear}`.
- **Punch with body suffix**: `<1..6>b`, for example `3b` → "left hook to the body"
  (orthodox).
- **Combination**: a string of token ids joined by `-`, for example `1-2-pivot_lead_45-3`.
- **Validation**: an unknown token is a **warning**, not an error. The player shows it as
  text and does not say it (spec edge case).

**Stance resolution**:

| Stance | `{lead}` | `{rear}` |
|---|---|---|
| orthodox | left | right |
| southpaw | right | left |

## Timeline (derived, engine only)

`expand(workout)` produces a flat list. Each item:

`{ index, block_index, block_title, rep (1-based), rep_count, segment, start_ms, end_ms }`

- Repetitions repeat the block's segments in order.
- A generated rest item (`kind = rest`, `duration_s = rest_between_s`) goes between
  repetitions.
- `total_ms` = `end_ms` of the last item.
- **Position**: `positionAt(elapsed_ms)` → `{ item, remaining_ms, finished }`. This is a
  pure function, found with a binary search.

## Cue list (derived, engine only)

`buildCues(item, seed, stance)` → ordered `{ at_ms, type, text }`. Types: `phase_start`,
`warning`, `timed`, `call`, `finish`. The rules are in research R9.

## Player state machine

```
idle ──start──▶ running ──pause / call interruption──▶ paused ──resume──▶ running
running ──last item ends──▶ finished
running / paused ──stop (confirmed)──▶ stopped
(app killed) ──app start with a fresh snapshot──▶ resume offer ──accept──▶ running at segment start
```

- Skip: move to the next item's start. Mark the current item as skipped.
- Restart segment: move to the current item's start.
- `finished` and `stopped` open the summary.

## Local database (drift)

**sessions**

| Column | Type | Note |
|---|---|---|
| `id` | text (uuid) | PK |
| `workout_id` | text | |
| `workout_json` | text | copy of the workout as run |
| `started_at` | datetime | UTC |
| `ended_at` | datetime | UTC |
| `active_ms` | int | elapsed time without pauses |
| `completed` | text (JSON int[]) | timeline indexes |
| `skipped` | text (JSON int[]) | timeline indexes |
| `stop_reason` | text | `finished`, `stopped` |
| `effort` | int? | 1–10 |
| `note` | text? | |
| `ratings` | text (JSON {criterion: 1–5}) | |

Rule: insert only if `active_ms` > 60 000 (FR-026).

**run_snapshot** (0 or 1 row)

| Column | Type |
|---|---|
| `workout_json` | text |
| `item_index` | int |
| `active_ms` | int |
| `completed`, `skipped` | text (JSON int[]) |
| `saved_at` | datetime |

Deleted when a session is saved or the user rejects the resume offer.

**settings** (key-value)

Keys: `stance` (`orthodox` default), `voice_enabled` (true), `keep_screen_on` (true),
`quick_timer` (JSON `{rounds, work_s, rest_s, prep_s, warning_s}`, default
`{3, 180, 60, 10, 10}`).

## Quick timer mapping

Quick timer values convert to a Workout with two blocks:

1. "Get ready": one `prep` segment of `prep_s` (omitted if `prep_s` = 0).
2. "Rounds": `repeat = rounds`, `rest_between_s = rest_s`, one `work` segment of `work_s`
   with `warning_s`, `cues = beeps`.
