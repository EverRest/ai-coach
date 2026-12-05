# Feature Specification: Progress

**Feature Branch**: `007-progress`

**Created**: 2026-12-05

**Status**: Draft

**Input**: User description: "Training history with a calendar. Session details. Weekly
volume. Trends of AI scores from weekly checks. Self-rating against AI metrics. Program
progress and mastery progress."

## User Scenarios & Testing *(mandatory)*

### User Story 1 - History and calendar (Priority: P1)

The user opens Progress and sees a calendar with training days marked, and a list of sessions.
A session opens its details: workout, time, rounds, effort, note, ratings, and links to
recordings and reports.

**Why this priority**: the user needs to see that training happens. Everything else builds on
history.

**Independent Test**: after 5 sessions, the calendar marks 5 days and each session opens with
the correct data.

**Acceptance Scenarios**:

1. **Given** saved sessions, **When** the user opens Progress, **Then** the calendar marks each
   training day and shows the count for the month.
2. **Given** a session in the list, **When** the user opens it, **Then** the details show all
   stored data and links to recordings and reports.
3. **Given** a session, **When** the user edits effort or note, **Then** the app stores the change.

---

### User Story 2 - Weekly volume (Priority: P2)

The user sees training volume per week for the last 12 weeks: active time, rounds and number
of sessions, split by equipment (shadow, bag, pads, rope).

**Why this priority**: volume shows consistency and overtraining risk.

**Independent Test**: with sessions over 3 weeks, the chart shows 3 bars with correct totals.

**Acceptance Scenarios**:

1. **Given** sessions over several weeks, **When** the user opens Volume, **Then** the chart
   shows active time per week, and a tap on a bar shows the split.

---

### User Story 3 - Technique trends (Priority: P2)

The user sees each metric score over time. Weekly check results are the main line. Other
reports show as separate points.

**Why this priority**: the progress chart proves that the training works.

**Independent Test**: after 3 weekly checks, the guard chart shows 3 points on the main line.

**Acceptance Scenarios**:

1. **Given** 2 or more weekly checks, **When** the user opens Technique, **Then** each metric
   shows a line of weekly check scores and the change from the first check.
2. **Given** a metric version change (feature 006), **When** the chart shows, **Then** the
   chart marks the version change point.

---

### User Story 4 - Feeling against fact (Priority: P3)

For each criterion that has both a self-rating and a metric, the user sees both lines on one
chart.

**Independent Test**: with 3 sessions that have ratings and reports, the chart shows both
lines.

**Acceptance Scenarios**:

1. **Given** sessions with ratings and reports, **When** the user opens the chart, **Then** the
   app shows both values per date on the same scale (0–100%).

---

### User Story 5 - Program and mastery progress (Priority: P3)

The user sees the current program progress (week n of N, done days, criteria results) and the
mastery count per library category.

**Acceptance Scenarios**:

1. **Given** a current program, **When** the user opens Progress, **Then** the app shows the week,
   the done days and the criteria results.
2. **Given** mastery statuses, **When** the user opens Progress, **Then** the app shows mastered
   items per category.

### Edge Cases

- No sessions yet. Progress shows an empty state with a link to the quick timer.
- A session is deleted. Totals and charts update.
- The user trains past midnight. The session counts on the start date.
- Time zone change. Dates use the local time of the session start.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The app MUST show a month calendar with training days marked.
- **FR-002**: The app MUST list sessions, newest first, with date, workout, active time and
  effort.
- **FR-003**: Session details MUST show all session data and links to recordings and reports.
- **FR-004**: The user MUST be able to edit effort, note and ratings, and delete a session.
- **FR-005**: The app MUST show weekly volume for the last 12 weeks: active time, rounds,
  sessions, split by equipment.
- **FR-006**: The app MUST show metric score trends with weekly checks as the main line.
- **FR-007**: Trend charts MUST mark metric version changes.
- **FR-008**: The app MUST show self-rating and metric score on one chart when both exist.
- **FR-009**: The app MUST show program progress and mastery counts.
- **FR-010**: All progress views MUST work with no network.

### Key Entities

- No new stored entities. Progress reads sessions (001), mastery (002), enrollments (003),
  recordings (005) and analyses (006).
- **Weekly summary** (derived): week, active time, rounds, sessions, split by equipment.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: Progress opens in less than 500 ms with 1 year of data (about 300 sessions).
- **SC-002**: The user finds any past session in less than 10 s.
- **SC-003**: Totals in charts match the session data exactly.

## Assumptions

- Streaks, badges and social sharing are out of scope.
- Health app and watch data are out of scope.
- Charts are simple and on the device. No server analytics.
