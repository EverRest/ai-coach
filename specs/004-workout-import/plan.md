# Implementation Plan: Workout Import (Phase 0 scope)

**Branch**: `004-workout-import` | **Date**: 2026-12-11 | **Spec**: [spec.md](spec.md)

## Summary

The user pastes text or selects a photo. The app sends it to a local server. The server asks
Claude for workouts in the schema of feature 001, validates them, and returns drafts with
warnings. The user reviews, edits and saves.

**In scope**: stories 1 and 2 (workout drafts).

**Deferred**: sign-in and backup (story 3), program generation (story 4), PDF (story 5),
export (story 6), program drafts from import.

## Technical Context

**Language/Version**: Rust 1.100 (server, minimum 1.99); Dart 3.13 / Flutter 3.47 (app).

**Primary Dependencies**: `laravel-rust` (beta); an HTTP client for the Claude Messages API;
`serde_json`. App: add `image_picker`. The app calls the server with `dart:io` `HttpClient`.

**Storage**: none on the server. App: one new column in `user_workouts` (schema v7) and two
settings (server URL, token).

**Testing**: `cargo test` (TDD: response parse, normalization, retry, daily limit; the Claude
call is behind one function that the tests replace); `dart test` for the validator program;
`flutter test` for the import client and screens.

**Target Platform**: server on the developer Mac; app on iOS 16+ / Android 8.0+.

**Performance Goals**: a text conversion in less than 30 s in 95% of cases (SC-002).

**Constraints**: the AI key stays on the server; no invalid workout reaches the app (SC-003);
offline features do not change.

**Scale/Scope**: 1 user; 1 endpoint; 2 new screens (import, review) and 1 settings screen.

## Constitution Check

| Principle | Status | Evidence |
|---|---|---|
| I. Offline-first | PASS | Only import needs the network. A failure keeps the input. |
| II. One workout schema | PASS | The server runs the Dart validator of `player_engine`. The app validates again. |
| III. One vocabulary | PASS | The prompt gets the token list from `player_engine`. |
| IV. AI measured facts | N/A | No analysis. |
| V. Test-first | PASS | Normalization and limit logic are TDD. |
| VI. Framework-independent core | PASS | `src/import/` has no framework import. The handler is thin. |
| VII. Privacy | PASS | The server stores no input and no result. |
| VIII. Solo-dev simplicity | PASS | One endpoint, no database, no queue. |
| IX. Localization-ready | PASS | UI text in ARB. Imported text keeps its language. |
| X. Original content | PASS | Imported items are private. |
| Technology: PostgreSQL, object storage | NOT USED YET | See Complexity Tracking. |
| Technology: Apple and Google sign-in | DEVIATION | See Complexity Tracking. |

**Post-design re-check**: PASS with the two items below.

## Project Structure

```text
backend/                      # Laravel for Rust application
├── src/import/               # input, prompt, reply parsing, limit (framework-free)
├── src/convert.rs            # Claude call, validator, one retry
└── src/http/handlers/        # POST /api/v1/import

packages/player_engine/bin/
└── validate.dart             # stdin JSON → errors and warnings; --vocabulary

app/lib/
├── import_client.dart
└── screens/
    ├── import_screen.dart    # text or photo, Convert, progress, retry
    ├── import_review_screen.dart  # drafts, warnings, photo, Edit, Save
    └── server_screen.dart    # URL and token
```

**Structure Decision**: one server crate. The validator stays in Dart, so there is one set of
rules.

## Implementation Order

1. **Spike**: create the Laravel for Rust app, serve one JSON route with a token check, test it.
   If the framework blocks this in half a day, use Axum directly and record it.
2. Validator program (TDD).
3. Import core: parse, validate, one retry, limit (TDD with recorded responses).
4. Endpoint and a `curl` check with the 6-round plan.
5. App: settings, client, import and review screens (text) — **MVP**.
6. Photo input.
7. Measure SC-001 with the 3 sample inputs. Adjust the prompt.

## Complexity Tracking

| Deviation | Why needed | Simpler alternative rejected because |
|---|---|---|
| One static token, no Apple/Google sign-in | Phase 0 has one user. | Not applicable: this is the simpler option. Add sign-in before a public release. |
| No PostgreSQL | Nothing to store until backup exists. | Not applicable. Add it with story 3. |
