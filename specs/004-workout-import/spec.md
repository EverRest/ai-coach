# Feature Specification: Workout Import and AI Generation

**Feature Branch**: `004-workout-import`

**Created**: 2026-12-05

**Status**: Draft

**Input**: User description: "Import a workout or a program from pasted text, a photo or
screenshot, or a PDF document. AI converts it to the workout schema and shows warnings for
inconsistent input. The user reviews, edits and saves. Generate a program from the setup
answers. Sign in with Apple or Google. Back up and restore user data."

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Import from text (Priority: P1)

The user pastes a workout description, for example "Round 3: heavy bag 10 s work with all
punches, 10 s rest, 18 times". The app sends it for conversion. The app shows a draft
workout or program, with a warning list. The user fixes the draft in the editor and saves it.

**Why this priority**: the developer has many programs in text form (chats, notes). Import
is the fastest way to fill the app with real content.

**Independent Test**: paste the developer's 6-round plan. The draft has 6 blocks with the
correct equipment, punch limits and the 10/10 × 18 intervals.

**Acceptance Scenarios**:

1. **Given** pasted text, **When** the user taps Convert, **Then** the app shows a draft within
   30 s with a progress state.
2. **Given** input with a missing value (no round duration), **When** the draft shows, **Then**
   the app uses a default (180 s) and shows a warning "Round duration not given, set 3 min".
3. **Given** input with a conflict ("2-min rounds" but drills of 4 min), **When** the draft
   shows, **Then** the app shows a warning that names both values and offers options.
4. **Given** a move that the vocabulary does not have, **When** the draft shows, **Then** the
   app maps it to the closest token with a warning, or keeps it as a note.
5. **Given** a draft, **When** the user saves, **Then** the app validates it with the player
   rules and stores it as a user workout or program with source "import".

---

### User Story 2 - Import from a photo (Priority: P1)

The user selects a photo or screenshot (for example an infographic with 11 blocks). The app
reads the text and the structure and shows a draft, as in story 1.

**Why this priority**: much training content exists as images (infographics, chat
screenshots).

**Independent Test**: import the developer's "Advanced boxing workout" infographic. The draft
has 11 blocks, each with its drills and durations, and a warning about the round length
conflict.

**Acceptance Scenarios**:

1. **Given** a photo, **When** the user taps Convert, **Then** the app shows a draft and the
   photo side by side for review.
2. **Given** an unreadable photo, **When** the conversion fails, **Then** the app says why
   and keeps the photo for a retry.

---

### User Story 3 - Sign in and backup (Priority: P1)

The user signs in with Apple or Google. Conversion and generation need sign-in. The app backs
up user data (workouts, programs, sessions, settings, mastery) to the server, and restores it
on a new phone. The user can delete the account and all server data.

**Why this priority**: AI calls cost money and need a user identity to set limits. Backup
protects months of training history.

**Independent Test**: sign in, create a workout, back up, delete the app, install, sign in,
restore. The workout and the history return.

**Acceptance Scenarios**:

1. **Given** the user is not signed in, **When** the user taps Convert, **Then** the app asks
   to sign in first. All offline features work with no sign-in.
2. **Given** a signed-in user, **When** the app is in the foreground and data changed, **Then**
   the app backs up within 1 hour, and the user can back up now.
3. **Given** a new install and sign-in, **When** a backup exists, **Then** the app offers to
   restore it.
4. **Given** the user deletes the account, **When** the user confirms, **Then** the server
   deletes all user data and the app signs out. Local data stays on the device.

---

### User Story 4 - Generate a program (Priority: P2)

The user answers the setup questions (level, stance, goal or priority, equipment, sessions per
week, optional style, weeks). The app generates a program with weekly focus, advance
criteria and workouts. The user reviews and saves it.

**Why this priority**: the developer already builds programs this way in a chat. In the app,
the result is runnable at once.

**Independent Test**: generate "intermediate, orthodox, angles and rhythm, gym with bag and
pads, 2 sessions per week, 4 weeks". The program has 4 weeks, 2 workout days per week and
valid workouts.

**Acceptance Scenarios**:

1. **Given** the answers, **When** the user taps Generate, **Then** the app shows a draft
   program within 60 s.
2. **Given** a draft program, **When** a workout needs equipment the user does not have,
   **Then** the draft shows a warning.

---

### User Story 5 - Import from a PDF document (Priority: P2)

The user selects a PDF that the user owns and selects a page range. The app extracts workouts
and exercises from those pages into private drafts.

**Why this priority**: the developer has training books and methods as PDF. Their drills can
become private workouts.

**Independent Test**: import pages with a drill section from a PDF. The app creates drafts with
the drills as segments.

**Acceptance Scenarios**:

1. **Given** a PDF, **When** the user selects pages 50–58 and converts, **Then** the app creates
   one or more drafts with a source note (file name and pages).
2. **Given** a scanned PDF with no text layer, **When** the user converts, **Then** the app reads
   the page images.
3. **Given** a range of more than 20 pages, **When** the user converts, **Then** the app asks
   for a smaller range.

---

### User Story 6 - Export a workout or program (Priority: P3)

The user exports a workout or program as a file and shares it. The developer uses this to
turn imported programs into bundled presets.

**Independent Test**: export a program and import the file on another phone. It is the same.

**Acceptance Scenarios**:

1. **Given** a workout, **When** the user taps Export, **Then** the app shares a schema-valid
   file.
2. **Given** an exported file, **When** the user opens it with the app, **Then** the app imports
   it with no AI call.

### Edge Cases

- The network drops during a conversion. The app keeps the input and offers a retry.
- The user reaches the daily AI limit. The app says when the limit resets.
- The AI returns an invalid workout. The server retries once, then returns an error. The app
  never stores an invalid workout.
- The input is not about training (a recipe). The app returns "No workout found".
- The input is in Ukrainian or Russian. Titles and notes keep the input language. Tokens are
  language-neutral.
- A restore meets local data on the phone. The app asks: replace local data or merge.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The app MUST accept text, an image (photo, screenshot) and a PDF page range as
  import input.
- **FR-002**: The server MUST convert the input to a draft workout or program in the schema of
  feature 001 and feature 003.
- **FR-003**: The server MUST validate each AI result with the same rules as the player. The
  server MUST NOT return an invalid result.
- **FR-004**: The draft MUST include warnings for: missing values with defaults, conflicting
  values, unknown moves, and ambiguous structure.
- **FR-005**: The user MUST review the draft before it is stored. The user MUST be able to open
  the draft in the workout editor.
- **FR-006**: Imported items MUST be private to the user and MUST store their source (text
  excerpt, image, or file name and pages).
- **FR-007**: PDF import MUST limit one conversion to 20 pages.
- **FR-008**: The app MUST support Sign in with Apple and Sign in with Google.
- **FR-009**: Conversion and generation MUST need sign-in. All other features MUST work with no
  sign-in and no network.
- **FR-010**: The server MUST apply a daily AI limit per user.
- **FR-011**: The app MUST back up user data to the server and restore it after sign-in on a new
  install.
- **FR-012**: The user MUST be able to delete the account and all server data from the app.
- **FR-013**: The app MUST generate a program from: level, stance, goal, equipment, sessions per
  week, weeks (1–8) and optional style.
- **FR-014**: Generated programs MUST use style archetypes, not real athlete names.
- **FR-015**: The app MUST export workouts and programs as schema-valid files and import them
  with no AI call.
- **FR-016**: Server data in transit MUST be encrypted.

### Key Entities

- **Import job**: user, input type, input reference, status (queued, running, done, failed),
  result draft, warnings, created at.
- **Warning**: type (default, conflict, unknown move, ambiguous), message, path in the draft,
  options.
- **Draft**: a workout or program not yet stored by the user.
- **Account**: user id, sign-in provider, created at, AI usage per day.
- **Backup**: user, snapshot of user data, created at, app version.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: For the developer's 3 sample inputs (6-round plan, infographic, advanced session
  text), 90% of segments come out correct with no manual fix.
- **SC-002**: A text conversion completes in less than 30 s in 95% of cases.
- **SC-003**: 0 invalid workouts reach the device from the server.
- **SC-004**: A restore on a new phone recovers 100% of workouts, programs and sessions.
- **SC-005**: Account deletion removes all server data within 24 hours.

## Assumptions

- This feature adds the server, its database and file storage. The plan selects the stack (constitution).
- The LLM is called only from the server. The app never holds an AI key.
- Phase 0 has one user. The daily limit protects against bugs and loops.
- Backup is a full snapshot, not a sync. Last write wins.

## Phase 0 First Version (2026-12-11)

The first version has stories 1 and 2 only, and it makes workout drafts only.

- One personal API token replaces sign-in. FR-008, FR-009, FR-011 and FR-012 are deferred.
- PDF import, program generation, program drafts and export are deferred.
- The server runs on the developer Mac and stores no data.

## Open Questions

- Copyright: PDF import is for the user's own private use. Should the app show a short notice
  on PDF import ("Use only material you have the right to use")? Default: yes.
