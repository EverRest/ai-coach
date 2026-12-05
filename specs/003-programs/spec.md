# Feature Specification: Programs

**Feature Branch**: `003-programs`

**Created**: 2026-12-05

**Status**: Draft

**Input**: User description: "Programs of several weeks. Each week has a focus, advance
criteria and a day schedule (workout or rest). A catalog of style archetype programs
('Distance and jab', 'Pressure and counter', 'Angles and rhythm'). The user sets a current
program and the home screen shows today's workout. A workout editor for blocks and segments.
First-run setup: stance, level, equipment, sessions per week."

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Follow a program (Priority: P1)

The user selects a program from the catalog and sets it as current. The home screen
("Today") shows today's workout from the program schedule, the week number and the week
focus. The user taps Start and trains. A saved session marks the day as done.

**Why this priority**: a plan for each day removes the daily question "what do I train
today?". It is the frame for the AI coach later.

**Independent Test**: set "Angles and rhythm" as current. Today shows the week 1 workout for
today. Finish it. The day shows as done.

**Acceptance Scenarios**:

1. **Given** a current program, **When** the user opens Today, **Then** the app shows the
   week number, the week focus and today's workout or "Rest day".
2. **Given** today's workout, **When** a session of it is saved, **Then** the day shows as done.
3. **Given** the user missed a workout day, **When** the user opens Today, **Then** the app
   offers the missed workout or today's workout. The user selects one.
4. **Given** no current program, **When** the user opens Today, **Then** the app shows the
   quick timer and a link to the catalog.

---

### User Story 2 - Browse the catalog (Priority: P1)

The user browses programs and single workouts. Filters: level, goal, style, equipment,
duration per session, sessions per week. A program page shows the description, the weeks
with focus, the schedule and the equipment.

**Why this priority**: the archetype programs are the main content of Phase 0.

**Independent Test**: filter by "advanced" and "bag". Only matching programs show.

**Acceptance Scenarios**:

1. **Given** the catalog, **When** the user applies filters, **Then** only matching items show.
2. **Given** a program page, **When** the user opens a week, **Then** the app lists the days
   with workout names and durations.

---

### User Story 3 - Week progression (Priority: P2)

At the end of a week, the app shows the week's advance criteria (for example "8 of 10 reps of
pivot without balance loss") as a checklist. The user confirms each criterion. If all pass,
the next week opens. If not, the app offers to repeat the week.

**Why this priority**: progression in the developer's programs depends on quality, not on the
calendar.

**Independent Test**: finish week 1. Leave one criterion unchecked. The app offers to repeat
week 1.

**Acceptance Scenarios**:

1. **Given** the last day of a week is done, **When** the user opens Today, **Then** the app
   shows the advance criteria checklist.
2. **Given** all criteria are checked, **When** the user confirms, **Then** week 2 becomes
   current.
3. **Given** a criterion is unchecked, **When** the user confirms, **Then** the app offers
   "Repeat week" or "Continue anyway".

---

### User Story 4 - Edit a workout (Priority: P2)

The user creates a workout or copies an existing one and edits it: add, move, copy and delete
blocks and segments; set duration, repeat, rest, equipment, drill, cue mode, call interval,
timed cues, partner flag and note. The user picks tokens and combinations from the library.
The editor shows the total time and validation errors.

**Why this priority**: the user adapts programs to the gym and to the day. Imported workouts
(feature 004) need fixes.

**Independent Test**: copy "Bag intervals", change block 3 repeat from 18 to 12, save, run.
The player runs 12 repetitions.

**Acceptance Scenarios**:

1. **Given** the editor, **When** the user changes a value, **Then** the total time updates at
   once.
2. **Given** an invalid value (duration 0), **When** the user saves, **Then** the app blocks
   the save and shows the field.
3. **Given** a preset workout, **When** the user edits it, **Then** the app edits a copy. The
   preset stays unchanged.
4. **Given** a combination field, **When** the user builds a combination, **Then** the user
   picks tokens from the library by category and sees the spoken text.

---

### User Story 5 - First-run setup (Priority: P3)

On the first start, the app asks: stance, level, equipment (bag, jump rope, partner for
pads), sessions per week and an optional style. The app suggests a matching program.

**Why this priority**: in Phase 0 the developer sets this once. Public onboarding comes in
Phase 1.

**Independent Test**: fresh install, answer the questions. The app suggests a program that
matches the level and equipment.

**Acceptance Scenarios**:

1. **Given** a fresh install, **When** the app opens, **Then** the setup shows. The user can
   skip it.
2. **Given** the answers, **When** setup ends, **Then** the app stores the settings and shows
   1–3 matching programs.

### Edge Cases

- A program needs equipment that the user does not have. The catalog marks it. The user can
  still select it.
- The user changes the current program in the middle of a week. The old progress stays
  stored. The new program starts at week 1.
- The user does more sessions than planned. Extra sessions count in history but do not move
  the schedule.
- A workout in the program is deleted by the user. The program uses its original preset copy.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: A program MUST have: title, author, description, level, style tags, goal,
  equipment, and 1–16 weeks.
- **FR-002**: Each week MUST have a focus text, optional advance criteria and 7 days. Each day
  is a workout or a rest day.
- **FR-003**: The user MUST be able to set one current program. The app MUST store the start
  date, the current week and the done days.
- **FR-004**: Today MUST show the current week, its focus and today's workout or rest.
- **FR-005**: A saved session of the scheduled workout MUST mark the day as done.
- **FR-006**: The catalog MUST filter by level, goal, style, equipment, session duration and
  sessions per week.
- **FR-007**: The app MUST bundle at least 3 archetype programs of 4 weeks: "Distance and jab",
  "Pressure and counter", "Angles and rhythm". Names MUST NOT use real athlete names.
- **FR-008**: The app MUST show advance criteria at the end of a week and handle pass, repeat
  and continue.
- **FR-009**: The editor MUST support all segment fields of the workout schema (feature 001).
- **FR-010**: The editor MUST validate with the same rules as the player and block an invalid
  save.
- **FR-011**: Editing a preset MUST create a user copy.
- **FR-012**: The editor MUST show the total time and the spoken text of combinations.
- **FR-013**: First-run setup MUST ask stance, level, equipment, sessions per week and an
  optional style. The user MUST be able to skip it and change it later in settings.
- **FR-014**: Programs and user workouts MUST be stored on the device and work with no network.
- **FR-015**: The user MUST be able to delete user workouts and user programs. Presets MUST NOT
  be deletable.

### Key Entities

- **Program**: title, author (editorial, user, import, AI), description, level, goal, style
  tags, equipment, weeks.
- **Week**: number, focus, advance criteria, 7 days.
- **Day**: weekday index, workout reference or rest.
- **Program enrollment**: program, start date, current week, done days, criteria results.
- **User workout**: a workout (feature 001 schema) owned by the user, with source (copy of a
  preset, created, imported).
- **User profile**: stance, level, equipment, sessions per week, style preference.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: From app open, the user starts today's workout in 2 taps.
- **SC-002**: The user edits one value in a workout and saves in less than 30 s.
- **SC-003**: The developer follows one archetype program for 4 weeks with the app only (no
  notes app, no screenshots).
- **SC-004**: 0 invalid workouts reach the player from the editor.

## Assumptions

- Archetype program content is written by the developer with AI help and checked by a coach.
  It is bundled as files.
- Days use weekday positions (Monday–Sunday). Rest days have no reminders in this feature.
- AI program generation from the setup answers comes in feature 004, because it needs the
  backend.

## Open Questions

- Does the user want reminders (notifications) on workout days? Default: no in Phase 0.
