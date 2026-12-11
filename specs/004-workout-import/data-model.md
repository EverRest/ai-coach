# Data Model: Workout Import

## Server

No stored data. Configuration in `backend/.env`:

| Name | Content |
|---|---|
| `IMPORT_TOKEN` | Random string, 32 bytes or more. |
| `ANTHROPIC_API_KEY` | AI key. |
| `VALIDATOR_BIN` | Path of the compiled validator. Default: `backend/validate`. |
| `IMPORT_DAILY_LIMIT` | Default 30. |

## Draft (response only)

- `workouts`: 1 or more objects of workout schema v1. The server replaces each `id` with a
  new unique id.
- `warnings`: list of Warning.

## Warning

| Field | Content |
|---|---|
| `type` | `default`, `conflict`, `unknown_move`, `ambiguous` |
| `workout` | Index in `workouts` |
| `path` | Path in the workout, for example `blocks[2].segments[0]` |
| `message` | Text for the user |
| `options` | Optional list of text |

Validator warnings (unknown token) have type `unknown_move`.

## App

- `user_workouts.source` = `import` (the value exists).
- `user_workouts.source_ref` (new, nullable, schema v7): the first 500 characters of the
  text, or the file name of the photo copy in the app documents folder.
- `settings`: `server_url`, `server_token`.
- When the user deletes a workout, the app deletes its photo if no other workout uses it.

## Rules

- The app sends text of 20 000 characters or less.
- The app scales a photo to 2000 px on the long side, JPEG. The server rejects more than 5 MB.
- The app validates each draft before it shows Save.
- The app uses only `https://` addresses. `http://` works for `127.0.0.1` and `localhost` only.
