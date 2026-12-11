# Data Model: Movement Library

**Feature**: 002-movement-library

## LibraryItem (bundled JSON, read-only)

| Field | Type | Required | Notes |
|---|---|---|---|
| `token` | string | yes | Vocabulary id, or combo id (`1-2-3`) for combinations |
| `category` | enum | yes | `stance`, `punches`, `defense`, `footwork`, `pivots_shifts`, `feints`, `combinations` |
| `name` | string | yes | |
| `summary` | string | yes | One line |
| `steps` | string[] | yes | ≥ 1, numbered in the UI |
| `feel` | string[] | no | |
| `mistakes` | string[] | no | ≥ 2 for non-combination items (check) |
| `nuances` | string[] | no | |
| `self_check` | string[] | no | |
| `safety` | string[] | no | |
| `variants` | string[] | no | Token ids |
| `related` | string[] | no | Combination ids |
| `aliases` | string[] | no | For search |
| `clips` | `{front?, side?}` | no | Asset paths `assets/clips/<token>_<angle>.mp4`, found by the build from `content/clips/`; orthodox, muted |
| `tokens` | string[] | combos only | Ordered tokens of the combination, shown as chips |

All text may hold `{lead}` and `{rear}`. Unknown fields are an error. Schema:
[contracts/library-item.schema.json](contracts/library-item.schema.json).

Bundle file: `{ "version": 1, "locale": "en", "items": [LibraryItem] }`.

## Mastery (SQLite, schema v4)

| Column | Type | Notes |
|---|---|---|
| `token` | text, PK | Item token |
| `status` | text | `learning`, `stable`, `mastered`; a row exists only when set |
| `changed_at` | datetime | |

"Clear" deletes the row. Count per category = rows with `mastered` whose item is in that
category, joined in memory.

## ShotEntry (CLI output)

`token`, `name`, `angles` (`front`, `side` — those not yet present), `length_s` = `5–10`.

## Train mapping

Every round is one work segment with `drill.combos` and voice cues (the engine speaks any token
or combination from `combos`). Round 1 and 3: `[item.token]`. Round 2: `item.related`, or
`[item.token]` when empty. Round 1 has a "slow" note and sparse calls; round 3 has the sparsest calls.
The test runs every real item through `validate()` (no errors, no warnings).

## State transitions

Mastery: none → learning → stable → mastered. The user may set any status at any time or
clear it. No automatic change in this feature.
