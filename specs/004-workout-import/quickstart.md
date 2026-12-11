# Quickstart: Workout Import

## Prerequisites

- Rust 1.99 or later, Node.js, the Laravel CLI for Rust.
- A Claude API key in `backend/.env`. Do not commit this file.
- Tailscale on the Mac and on the phone.

## Start

1. `cd packages/player_engine && dart compile exe bin/validate.dart -o ../../backend/validate`
2. Set the values of [data-model.md](data-model.md) in `backend/.env`.
3. `cd backend && cargo run`
4. `tailscale serve --bg 8000`
5. In the app: Settings → Server. Enter the HTTPS address and the token.

## Checks

| Step | Expected result |
|---|---|
| `curl http://127.0.0.1:8000/up` | 200 |
| `POST /api/v1/import` with no token | 401 |
| Paste the 6-round plan, Convert | 6 blocks, correct equipment and 10/10 × 18 intervals, in less than 30 s |
| Select the "Advanced boxing workout" infographic | 11 blocks and a round length warning; the photo is visible |
| Paste a recipe | "No workout found" |
| Stop the server, Convert | Error, input stays, Retry works after the start |
| Airplane mode, start a saved imported workout | The player runs |

Contract: [contracts/import-api.yaml](contracts/import-api.yaml).

## Tests

`cd backend && cargo test`, `cd packages/player_engine && dart test`, `cd app && flutter test`.
