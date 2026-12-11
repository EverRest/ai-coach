# Research: Workout Import

## 1. Server framework

**Decision**: Laravel for Rust (public beta, built on Axum and Tokio). Run a spike first.

**Rationale**: the constitution selects it. The docs state Rust 1.99 or later and Node.js for
the default scaffold. The scaffold includes a React frontend that this API does not use. The
spike finds what we can remove.

**Alternatives**: plain Axum (fallback if the spike fails).

**Spike result (2026-12-11)**: PASS. `laravel-rust 0.3.0` with `default-features = false` serves
the JSON route. We removed the frontend, the database, sessions and the example code. Session,
cache and queue drivers must be `memory`, `memory` and `sync`. `client::fake()` replaces the
Claude call in tests, so no code abstraction is necessary. Axum is not necessary.

**Note**: the Laravel CLI for Rust installs to `~/.laravel/bin`. A PHP `laravel` command can
hide it. Check `laravel --version`.

Source: https://laravel.com/rust/docs/installation

## 2. Validation of AI results

**Decision**: compile `packages/player_engine/bin/validate.dart` with `dart compile exe`. The
server runs it as a child process.

**Rationale**: FR-003 needs the same rules as the player. A Rust copy of the rules drifts.

**Alternatives**: port the validator to Rust; validate only with JSON Schema (it misses the
cross-field rules).

## 3. Claude call

**Decision**:

- Raw HTTP, `POST https://api.anthropic.com/v1/messages`, `anthropic-version: 2026-10-21`.
  There is no official Rust SDK.
- Model `claude-opus-5-5`, `output_config.effort: "medium"`, no `thinking` field, no sampling
  fields, `max_tokens: 16000`.
- `fallbacks: "default"` with header `anthropic-beta: server-side-fallback-2026-07-01`.
- A photo is one base64 `image` block before the text block.
- Check `stop_reason` first: `refusal` and `max_tokens` are errors.

**Output format**: the prompt carries the workout schema and the token list. The server takes
the JSON object from the text and validates it. On errors it sends them back once (spec edge
case). The spike also tries `output_config.format`: structured outputs do not support
`oneOf` or number limits, so the schema needs an adapted copy. Use it only if the adapted
copy is accepted.

**Cost**: input $4 and output $20 for 1 million tokens. One conversion is about $0.05–0.15
(estimate, not measured). Compare `claude-sonnet-5-5` after SC-001 is measured.

## 4. Network and encryption (FR-016)

**Decision**: the server listens on `127.0.0.1`. The phone reaches it through
`tailscale serve`, which gives an HTTPS address. No TLS code.

**Rationale**: the token and the photos never travel as clear text. It also works away from
the home network.

**Alternatives**: plain HTTP on the home Wi-Fi (breaks FR-016); a self-signed certificate
(needs trust setup on both phones).

## 5. Daily limit (FR-010)

**Decision**: a counter in memory, 30 conversions for each day.

**Rationale**: it protects against loops. A server restart resets it. Also set a spend limit
in the Claude Console.

## 6. Synchronous request

**Decision**: one request, no job queue. The server waits up to 80 s for each Claude call and the app waits up to 180 s.

**Rationale**: one user. The "Import job" entity of the spec is not needed.

## 7. Copyright notice

PDF import is deferred, so the notice is deferred.
