<!--
Sync Impact Report
- Version change: template → 1.0.0 (initial ratification)
- Principles added: I–X (all new)
- Sections added: Technology Constraints, Development Workflow, Governance
- Removed sections: none
- Deferred TODOs: none
-->

# AI Coach Constitution

AI Coach is a mobile boxing training app (Android and iOS). It combines a structured
workout player, a movement library, programs, and AI technique analysis in one loop:
train → record → analyze → adapt the next workout.

## Core Principles

### I. Offline-First Training

- The app MUST run every training feature with no network connection.
- The local database on the device is the source of truth for user data.
- Network features (import, analysis, backup) MUST fail without loss of local data.

Rationale: users train in gyms and basements with poor signal. A timer that stops is a
broken product.

### II. One Workout Schema

- The player, the editor, the import, the AI generator and the preset programs MUST use
  the same versioned Workout JSON schema.
- The server MUST validate every Workout JSON that an AI produces before the app stores it.
- A schema change MUST increase the schema version and MUST include a migration.

Rationale: one schema keeps every producer and consumer of workouts compatible.

### III. One Movement Vocabulary

- Every punch, defense, footwork move, feint and rhythm command has one token id.
- Tokens use `lead` and `rear`, not `left` and `right`. The app converts them to left or
  right from the user's stance.
- Workouts, voice cues, library items and AI reports MUST refer to the same token ids.

Rationale: a shared vocabulary links training, explanations and feedback. Southpaw
support then costs no extra content.

### IV. AI Reports Measured Facts Only

- Scores and timestamps in an analysis report MUST come from computed metrics.
- The LLM explains metrics and keyframes. The LLM MUST NOT invent scores or faults that
  the metrics do not show.
- Each report MUST state which metrics it used.

Rationale: users trust feedback only when it is consistent from session to session.

### V. Test-First for Business Logic (NON-NEGOTIABLE)

- The player engine, the metrics, the schema validation and the import normalization
  MUST be built with TDD: write the test, see it fail, then implement.
- UI code needs tests only where it holds logic.

Rationale: a wrong timer or a wrong score breaks the core promise of the app.

### VI. Framework-Independent Core

- The player engine is pure Dart with no Flutter UI dependency.
- The metrics module is a Rust crate with no web framework dependency.
- The HTTP layer stays thin, so we can replace the backend framework in days.

Rationale: Laravel for Rust is in beta. The core logic must survive a framework change.

### VII. Privacy by Default

- Raw training video stays on the device.
- Only pose keypoints and selected keyframes go to the server, and only after the user
  starts an analysis.
- The user can delete all server data from the app.

Rationale: users record themselves at home. Video upload is a trust and cost risk.

### VIII. Solo-Developer Simplicity

- Build the smallest thing that delivers the user value of the current phase.
- No speculative features, no abstraction with one implementation, no new dependency for
  what a few lines can do.
- Phase 0 has one user: the developer. Build for that user first.

Rationale: one developer must ship, maintain and use this product.

### IX. Localization-Ready

- All UI strings, voice cues and library texts MUST be localizable.
- The default locale is `en`. Other locales come later with no code change.
- User-created and imported content keeps its original language.

Rationale: localization added late costs a rewrite of every screen.

### X. Original Content Only

- App content (library texts, programs, media) MUST be original work or licensed work.
- Books, articles and third-party videos are reference sources only. We MUST NOT copy
  their text, images or video into the app.
- Programs MUST NOT use real athlete names or likenesses without written consent. Use
  style archetypes instead.

Rationale: copyright and publicity rights can block an App Store or Google Play release.

## Technology Constraints

- Mobile app: Flutter (Android and iOS), drift (SQLite) for local storage, ARB files for
  localization.
- Backend: Laravel for Rust (on Axum and Tokio), PostgreSQL, S3-compatible object storage.
- Pose detection: on the device (ML Kit or MediaPipe).
- LLM: Claude (vision and structured output), called only from the backend.
- Authentication: Sign in with Apple and Sign in with Google.

## Development Workflow

- Every feature follows Spec Kit: specify → clarify → plan → tasks → implement.
- Specs and plans are written in Simplified Technical English (STE): short sentences, one
  instruction per sentence, active voice, one meaning per word.
- Specs describe WHAT and WHY. Plans describe HOW.
- A feature is done when its acceptance scenarios pass on a real Android device and a real
  iOS device.
- Release phases: Phase 0 is personal use through TestFlight and APK. Phase 1 is a public
  store release.

## Governance

- This constitution has priority over other project practices.
- An amendment needs a written reason, a version change and an update of the specs that the
  amendment affects.
- Versioning: MAJOR for a removed or redefined principle, MINOR for a new principle or
  section, PATCH for a clarification.
- Every plan MUST include a Constitution Check against these principles. A plan that breaks
  a principle MUST write down the reason in its Complexity Tracking section.

**Version**: 1.0.0 | **Ratified**: 2026-12-05 | **Last Amended**: 2026-12-05
