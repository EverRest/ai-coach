# AI Coach

Boxing training app for Android and iOS. Specs are in `specs/`, decisions in `docs/`.

## Folders

- `packages/player_engine/` — pure Dart engine (workout schema, timeline, cues, player).
- `packages/movement_library/` — pure Dart movement library (items, search, content check). Content: `content/library/*.yaml`; clips: `content/clips/<token>_<front|side>.mp4`.
- `app/` — Flutter app.
- `spikes/` — throwaway device experiments. Delete after their gate.
- `app/assets/programs/` — bundled 4-week programs (schema: `specs/003-programs/contracts/program.schema.json`). The engine tests validate them.

## Commands

```bash
# engine
cd packages/player_engine && dart test && dart analyze
cd packages/movement_library && dart test && dart analyze
dart run packages/movement_library/bin/build.dart   # content/library → app/assets/library/library.json
dart run packages/movement_library/bin/check.dart   # content check, exit 1 on any problem
dart run packages/movement_library/bin/shots.dart   # clips still to film

# app
cd app && flutter test && flutter analyze
cd app && dart run build_runner build --delete-conflicting-outputs   # after a change to lib/db.dart
cd app && flutter gen-l10n                                           # after a change to lib/l10n/*.arb

# run on a phone (use release for timing and background checks)
cd app && flutter run -d <device-id> --release

# Android build
cd app && flutter build apk --release
```

iOS needs Xcode: `sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer`,
then open `app/ios/Runner.xcworkspace` and set a signing team.

Device checks are in `specs/001-workout-player/quickstart.md`.

## Import server (feature 004)

`backend/` is a Laravel for Rust API. It converts a text or a photo to workout drafts.

```sh
cd packages/player_engine && dart compile exe bin/validate.dart -o ../../backend/validate
cd ../../backend
cp .env.example .env   # set APP_KEY, IMPORT_TOKEN, ANTHROPIC_API_KEY
cargo test
cargo run              # http://127.0.0.1:8000
tailscale serve --bg 8000
```

In the app, open Settings → Import server. Enter the `https://` address and the token.
Compile the validator again after a change in `packages/player_engine`.
