# Feature Specification: Workout Player

**Feature Branch**: `001-workout-player`

**Created**: 2026-12-05

**Status**: Draft

**Input**: User description: "A boxing workout player. It runs a quick round timer and
structured workouts (blocks, segments, intervals, equipment, drills). It calls combinations,
directions and rhythm commands by voice over the user's music. It works with the screen
locked. It saves each session with effort and self-rating."

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Quick round timer (Priority: P1)

The user wants a boxing timer with no setup. The user opens the quick timer, selects a
preset or sets rounds, work time, rest time, preparation time and the end-of-round warning.
The user starts the timer, puts the phone down and trains. The app signals each phase change
with a sound. The timer continues when the screen is locked and when music plays.

**Why this priority**: A reliable timer is the minimum useful product. The user can train
with it from day one, before programs, library or AI exist.

**Independent Test**: Start the "12 × 3 min" preset, lock the screen, play music from another
app, and train for 3 rounds. Each phase change has a signal at the correct time.

**Acceptance Scenarios**:

1. **Given** the quick timer screen, **When** the user selects the preset "3 × 3 min" and
   taps Start, **Then** the app counts down a preparation phase, then 3 work phases of 180 s
   with 60 s rest phases between them, and a finish signal after the last round.
2. **Given** a running round with a 10 s warning set, **When** 10 s of the round remain,
   **Then** the app plays the warning signal.
3. **Given** a running timer, **When** the user locks the screen, **Then** the timer and the
   signals continue.
4. **Given** music plays from another app, **When** the app plays a signal, **Then** the
   music volume goes down for the signal and returns after it. The music does not stop.
5. **Given** the user changed the quick timer values, **When** the user opens the quick timer
   again, **Then** the app shows the last values.

---

### User Story 2 - Run a structured workout (Priority: P1)

The user selects a workout that has blocks and segments, for example "Round 1: shadow, jab
only", "Round 3: bag, 10 s work / 10 s rest × 18", "Jump rope 10 min". The player runs the
segments in order. For each segment the screen shows the block name, the phase (work, rest,
preparation), the remaining time, the equipment, the drill (allowed punches, combinations or
exercise) and the next segment.

**Why this priority**: Real boxing workouts are not "N equal rounds". The user's own programs
mix equipment, punch limits, intervals inside a round and timed blocks. The player is the
core of every other feature.

**Independent Test**: Run the bundled sample workout "Bag intervals". The player runs all
6 blocks in order with the correct durations and shows the correct drill for each segment.

**Acceptance Scenarios**:

1. **Given** a block with repeat 18 and the segments "work 10 s" and "rest 10 s", **When**
   the player runs the block, **Then** the player runs 18 work and 18 rest segments and shows
   the repetition counter ("7 / 18").
2. **Given** a block with a rest between repetitions, **When** one repetition ends, **Then**
   the player inserts the rest before the next repetition and not after the last one.
3. **Given** a running segment, **When** the user looks at the screen from 2 m away, **Then**
   the user can read the remaining time and see the phase from its color.
4. **Given** a running workout, **When** the user opens the workout overview, **Then** the
   app shows the total time, the time that remains, and the current position.
5. **Given** a segment that needs a partner (pads), **When** the segment starts, **Then** the
   screen shows the partner instructions.

---

### User Story 3 - Voice cues during work (Priority: P2)

During a work segment the app calls actions by voice, as a coach does on the pads:

- combinations from the segment's combination set, at random intervals in a set range;
- direction and rhythm commands ("left", "exit", "pause", "burst") at random;
- timed phase cues inside a round ("0:30 feints and jabs", "1:00 short explosive combination").

The app says punches and moves with the correct side for the user's stance.

**Why this priority**: Voice cues turn the timer into a coach. They train reaction and keep
the user on the drill without a look at the screen.

**Independent Test**: Run a 2-minute segment with 4 combinations and a call interval of
4–7 s. The app calls only these combinations, with gaps from 4 to 7 s, and no call starts in
the last 2 s of the segment.

**Acceptance Scenarios**:

1. **Given** a segment with a combination set and a call interval of 4–7 s, **When** the
   segment runs, **Then** each gap between calls is from 4 s to 7 s and every call is from the
   set.
2. **Given** a segment with timed cues at 30 s and 60 s, **When** the segment reaches 30 s,
   **Then** the app says the 30 s cue.
3. **Given** the user's stance is southpaw, **When** the app calls a "lead hook", **Then** the
   app says "right hook".
4. **Given** the cue mode of a segment is "beeps only" or "silent", **When** the segment runs,
   **Then** the app does not speak.
5. **Given** a call and a phase signal are due at the same time, **When** they meet, **Then**
   the phase signal plays and the call is skipped.

---

### User Story 4 - Control and interruptions (Priority: P2)

The user can pause, resume, skip to the next segment, go back to the start of the current
segment, and stop the workout. The workout survives a phone call and a restart of the app.

**Why this priority**: Real training has interruptions: a call, a water break, a broken
glove lace. A lost 90-minute session is a serious failure.

**Independent Test**: Start a workout, receive a phone call, end the call. The workout is
paused at the correct position. Force-close the app and open it. The app offers to resume.

**Acceptance Scenarios**:

1. **Given** a running workout, **When** a phone call starts, **Then** the player pauses.
2. **Given** the app was closed by the system during a workout, **When** the user opens the
   app, **Then** the app offers to resume at the last segment, at its start.
3. **Given** a running workout, **When** the user taps Skip, **Then** the player starts the
   next segment.
4. **Given** the screen is unlocked during a workout, **When** the user touches the screen by
   accident, **Then** no control acts. Controls need a deliberate action (a long press or an
   unlock control).
5. **Given** a running workout, **When** the user taps Stop and confirms, **Then** the app
   ends the workout and opens the summary.

---

### User Story 5 - Session summary and self-rating (Priority: P3)

When a workout ends or stops, the app shows a summary: total time, completed rounds, and
completed and skipped segments. The user enters effort (1–10), an optional note, and an
optional self-rating (1–5) for each criterion of the workout, for example "balance after
pivot" and "guard after combinations". The app saves the session.

**Why this priority**: Session history is the input for progress and for later AI
comparison ("you rated your guard 4, the analysis shows 2"). The player is useful without it.

**Independent Test**: Finish a workout, enter effort 7 and two ratings, and open the history.
The session shows with the correct values.

**Acceptance Scenarios**:

1. **Given** a workout ends, **When** the summary opens, **Then** the app shows total time,
   completed rounds, and completed and skipped segments.
2. **Given** the summary, **When** the user saves effort, note and ratings, **Then** the
   session stores them with a copy of the workout as it was run.
3. **Given** the summary, **When** the user closes it with no input, **Then** the app saves
   the session with no effort and no ratings.

---

### Edge Cases

- A workout has a segment with a duration of 0 s or a repeat of 0. The app refuses the
  workout and names the invalid item.
- A combination contains an unknown token. The app shows the token as text and does not say
  it. The workout still runs.
- A segment is shorter than the call interval. The app makes no call in that segment.
- The headphones disconnect during a workout. The workout continues and the sound goes to
  the phone speaker.
- The phone is in silent mode. The app warns before the start that signals will not be heard.
- The battery saver is on. The timer stays accurate.
- The user changes the stance during a paused workout. The next call uses the new stance.
- A workout is very long (more than 2 hours). The player runs it with the same accuracy.

## Requirements *(mandatory)*

### Functional Requirements

**Quick timer**

- **FR-001**: The app MUST provide a quick timer with these settings: number of rounds, work
  time, rest time, preparation time, end-of-round warning time.
- **FR-002**: The app MUST provide these quick timer presets: 3 × 3 min, 12 × 3 min,
  10 s / 10 s × 18, Tabata (20 s / 10 s × 8).
- **FR-003**: The app MUST keep the last quick timer settings.
- **FR-004**: The app MUST start a quick timer in 2 taps or fewer from the home screen.

**Structured workouts**

- **FR-005**: The app MUST run a workout that has an ordered list of blocks. Each block has an
  ordered list of segments, a repeat count and an optional rest between repetitions.
- **FR-006**: Each segment MUST have a kind (preparation, work or rest) and a duration.
- **FR-007**: A work segment MAY have equipment (shadow, bag, pads, jump rope, none), a drill
  (allowed punches, a combination set, or one exercise), a cue mode (voice, beeps only,
  silent), a call interval range, timed cues, a direction and rhythm command set, a partner
  flag, an intensity range and a note.
- **FR-008**: The app MUST validate a workout before it runs. The app MUST refuse an invalid
  workout and name the first invalid item.
- **FR-009**: The player MUST show the block name, the phase, the remaining time, the
  equipment, the drill, the repetition counter and the next segment.
- **FR-010**: The player MUST use a different screen color for work, rest and preparation.
- **FR-011**: The app MUST include at least 3 sample workouts: "Bag intervals" (from the
  developer's 6-round plan), "Angles and rhythm" (advanced, long), and "Daily technique
  15 min".

**Sound and voice**

- **FR-012**: The app MUST play a distinct signal at the start of work, the start of rest,
  the end-of-round warning and the end of the workout.
- **FR-013**: The app MUST play signals and voice over audio from other apps. Other audio
  MUST go down in volume during a signal and MUST NOT stop.
- **FR-014**: In voice mode, the app MUST call items from the segment's combination set and
  command set at random gaps inside the call interval range.
- **FR-015**: The app MUST NOT start a call in the last 2 s of a segment.
- **FR-016**: The app MUST say timed cues at their set time inside the segment.
- **FR-017**: The app MUST say lead and rear moves as left or right from the user's stance.
- **FR-018**: All spoken text and on-screen text MUST be localizable. The default language is
  English.

**Control and reliability**

- **FR-019**: The user MUST be able to pause, resume, skip a segment, restart the current
  segment and stop the workout.
- **FR-020**: The timer and the sound MUST continue when the screen is locked and when the app
  is in the background.
- **FR-021**: The app MUST show the current phase and remaining time on the lock screen.
- **FR-022**: The app MUST pause the workout when a phone call starts.
- **FR-023**: The app MUST save the workout position at least every 5 s. After an unexpected
  app close, the app MUST offer to resume at the start of the saved segment.
- **FR-024**: The app MUST protect controls from accidental touches during a workout.
- **FR-025**: The app MUST keep the screen on during a workout if the user selects this.

**Sessions**

- **FR-026**: The app MUST save a session for each workout that runs for more than 60 s. The
  session MUST contain the start time, the end time, a copy of the workout, the completed and
  skipped segments, and the stop reason (finished or stopped).
- **FR-027**: The summary MUST let the user enter effort (1–10), a note, and a rating (1–5)
  for each self-rating criterion of the workout. All inputs are optional.
- **FR-028**: The app MUST store sessions on the device and MUST work with no network.

### Key Entities

- **Workout**: a named, versioned plan. It has a level, style tags, needed equipment, tips,
  self-rating criteria and an ordered list of blocks.
- **Block**: a named group of segments with a repeat count and an optional rest between
  repetitions.
- **Segment**: one timed phase. It has a kind, a duration and optional work details
  (equipment, drill, cue settings, partner flag, intensity, note).
- **Movement token**: one id for a punch, defense, footwork move, feint or rhythm command,
  for example `1`, `3b`, `slip_lead`, `pivot_lead_45`, `pause`. Each token has a display name
  and a spoken phrase. Lead and rear tokens resolve to left or right from the stance.
- **Combination**: an ordered list of movement tokens, for example
  `1-2-pivot_lead_45-3-exit`.
- **Session**: one run of a workout. It has times, a workout copy, completed and skipped
  segments, a stop reason, effort, note and ratings.
- **User settings**: stance (orthodox or southpaw), language, voice on or off, keep screen on,
  last quick timer values.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: Timer drift is less than 0.5 s over a 2-hour workout, with the screen locked.
- **SC-002**: A phase signal plays within 100 ms of its due time.
- **SC-003**: The user starts a quick timer in less than 5 s from app open.
- **SC-004**: The developer completes 10 real training sessions with the player and loses no
  session.
- **SC-005**: In a 3-minute segment with a call interval of 4–7 s, the app makes from 25 to
  45 calls, and all calls come from the segment's sets.
- **SC-006**: After an unexpected app close, the user resumes the workout in less than 10 s.

## Assumptions

- Phase 0 has one user: the developer. Programs, the workout editor and import come in later
  features. Until then, workouts come from the bundled samples.
- Voice uses the device text-to-speech in Phase 0. Recorded human voice is a later option.
- The stance setting exists in this feature as a simple setting. Onboarding comes later.
- Watch apps, heart-rate devices and health app sync are out of scope.
- The "record this round" control is out of scope. Feature 005 adds it to the player.
- The movement vocabulary is a fixed list in the app for this feature. The library with
  explanations comes in feature 002.
