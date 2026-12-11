# Tasks: Workout Import (Phase 0 first version)

**Input**: plan.md, research.md, data-model.md, contracts/import-api.yaml, quickstart.md

TDD is required for business logic (constitution V): write the test, see it fail, implement.

## Phase 1: Setup

- [x] T001 Install the Laravel CLI for Rust and create the application in `backend/`
- [x] T002 Spike in `backend/`: one JSON route with a bearer token check and a test; remove the unused frontend and database; record the result in `specs/004-workout-import/research.md` (fallback: Axum)

## Phase 2: Foundational

- [x] T003 Write tests for the validator program in `packages/player_engine/test/validate_cli_test.dart`: valid workout, errors, unknown token warning, `--vocabulary`
- [x] T004 Implement `packages/player_engine/bin/validate.dart`: stdin is a JSON list of workouts, stdout is `[{errors,warnings}]` with `{path,message}`

## Phase 3: User Story 1 - Import from text (P1, MVP)

**Independent test**: paste the 6-round plan; the draft has 6 blocks with correct intervals.

- [x] T005 [US1] Write tests for reply parsing and normalization in `backend/src/import/`: JSON object taken from text, new unique `id`, validator warnings become `unknown_move`, empty list is `no_workout`
- [x] T006 [US1] Write tests for the flow with a fake Claude call in `backend/src/import/`: one retry on invalid result, then `invalid_result`; `refusal` and `max_tokens` are errors; daily limit (default 30)
- [x] T007 [US1] Implement parse, normalize, flow and limit in `backend/src/import/`, with the prompt (workout schema and vocabulary)
- [x] T008 [US1] Implement the Claude call in `backend/src/convert.rs` (model `claude-opus-5-5`, effort `medium`, `max_tokens` 16000, `fallbacks: "default"`)
- [x] T009 [US1] Implement `POST /api/v1/import` for `text` (20000 characters or less) in `backend/src/http/handlers/`, with HTTP tests for 200, 401, 422, 429, 502
- [x] T010 [US1] Add `source_ref` (nullable) to `user_workouts`, schema v7, and settings `server_url`, `server_token` in `app/lib/db.dart` (test first)
- [x] T011 [US1] Write tests and implement `app/lib/import_client.dart` with `dart:io` `HttpClient` (90 s timeout, error codes, validate each draft)
- [x] T012 [US1] Implement `app/lib/screens/server_screen.dart` and its Settings tile
- [x] T013 [US1] Implement `app/lib/screens/import_screen.dart` (progress, retry, input kept) and `import_review_screen.dart` (drafts, warnings, Edit, Save with source `import`), with widget tests and ARB strings

## Phase 4: User Story 2 - Import from a photo (P1)

**Independent test**: import the infographic; 11 blocks, a round length warning, photo visible.

- [x] T014 [US2] Add `image` input (JPEG or PNG, 5 MB or less, 413 above) to `backend/src/import/` and the handler (test first)
- [x] T015 [US2] Add `image_picker` (long side 2000 px) to `app/`, with iOS photo usage text; copy the saved photo to documents and show it in `import_review_screen.dart`
- [x] T016 [US2] Delete the photo copy when no workout uses it, in `app/lib/db.dart` or its caller (test first)

## Phase 5: Polish

- [x] T017 [P] Add `backend/.env.example` and the backend commands to `README.md`
- [ ] T018 Run the quickstart checks with a real API key and measure SC-001 and SC-002 (needs Pavlo: key, samples)
- [ ] T019 Check import on the phone through `tailscale serve` (needs Pavlo: phone, Tailscale)

## Dependencies

Setup → Foundational → US1 → US2 → Polish. T003–T004 and T002 can run in parallel.
