# Data Model: Programs

## Program (bundled JSON, v1)

| Field | Required | Notes |
|---|---|---|
| `version` | yes | `1` |
| `id`, `title`, `author`, `description` | yes | `author`: `editorial`, `user`, `import`, `ai` |
| `level` | yes | `beginner`, `intermediate`, `advanced` |
| `goal` | yes | text |
| `style_tags`, `equipment` | no | `equipment` uses the workout schema values |
| `workouts` | yes | map id → Workout v1; ids start with the program id |
| `weeks` | yes | 1–16 |

Week: `focus` (required), `criteria` (string list, optional), `days` (exactly 7 entries, each a
workout id or `null` for rest; at least one workout day).

Rules: every day id exists in `workouts`; every workout passes `validate()`; the map key equals
the workout `id`. Schema: [contracts/program.schema.json](contracts/program.schema.json).

## SQLite (schema v5)

`user_workouts`: `id` (PK), `json`, `source` (`copy`, `created`, `import`), `copied_from`
(nullable), `updated_at`.

`enrollments`: `program_id` (PK), `current` (bool, at most one true), `started_at`, `week`
(0-based), `done` (JSON list of day indexes of this week), `criteria` (JSON: week → checked list),
`completed_at` (nullable).

Settings keys: `level`, `equipment` (JSON), `sessions_per_week`, `style`, `setup_done`.

## State transitions

not enrolled → set current → week 0. Another program set current → old row keeps its progress,
`current` = false; the new one starts at week 0.

week N → review: all criteria checked → N+1; "Repeat week" → N with `done` empty;
"Continue anyway" → N+1. After the last week → `completed_at` set.
