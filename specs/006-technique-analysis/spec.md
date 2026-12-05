# Feature Specification: Technique Analysis

**Feature Branch**: `006-technique-analysis`

**Created**: 2026-12-05

**Status**: Draft

**Input**: User description: "Analyze a recorded round. Compute metrics from keypoints:
guard height, hand return, stance width, balance, tempo. Send keypoints and selected
keyframes to the server. AI writes a report from the metrics and keyframes: scores per area,
strengths, weaknesses, one main fix, timestamps, links to library items. The home screen shows
the focus of the week. The user can generate a workout for a weakness."

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Get a report for a round (Priority: P1)

The user opens a recording with status "Ready for analysis" and taps Analyze. The app
explains what leaves the phone (keypoints and up to 10 still images, no video) and asks for
consent the first time. A notification says when the report is ready. The report shows:

- a score from 1 to 10 per area: guard, hand return, stance, balance, tempo;
- 2–3 strengths and 2–3 weaknesses;
- one main fix, with the reason and a link to the library item;
- moments with timestamps; a tap plays the video at that moment if the video still exists;
- the metrics used and their values.

**Why this priority**: this is the core promise of the product: feedback on your own
technique.

**Independent Test**: analyze a 3-minute shadowboxing round. A report with 5 scores, the main
fix and at least 3 timestamped moments opens in less than 2 minutes.

**Acceptance Scenarios**:

1. **Given** a ready recording, **When** the user taps Analyze for the first time, **Then** the
   app shows what data leaves the phone and asks for consent.
2. **Given** consent, **When** the analysis completes, **Then** the app shows a notification and
   the report.
3. **Given** a report moment "Guard dropped after the cross at 1:42", **When** the user taps it,
   **Then** the video plays from 1:40.
4. **Given** a report, **When** the user taps the main fix, **Then** the related library item
   opens.

---

### User Story 2 - Trustworthy and repeatable scores (Priority: P1)

Scores and moments come only from computed metrics. The AI explains them with the keyframes.
The AI does not add faults that the metrics do not show. Two analyses of the same recording
give the same scores. A low-quality recording gets no scores, only the reason.

**Why this priority**: the user stops trusting the coach after one invented fault
(constitution IV).

**Independent Test**: analyze the same recording twice. The scores and moments are equal.

**Acceptance Scenarios**:

1. **Given** the same recording, **When** it is analyzed twice, **Then** all scores and moment
   times are equal.
2. **Given** a recording marked "Low quality", **When** the user taps Analyze, **Then** the app
   explains the reason and how to fix the setup. No scores show.
3. **Given** a report text, **When** it names a fault, **Then** the fault matches a metric that
   is below its threshold.

---

### User Story 3 - Focus of the week (Priority: P2)

The home screen shows one focus from the latest reports, for example "Bring the rear hand back
to the chin after the cross". The focus has a link to the library and to a drill.

**Why this priority**: one clear focus changes training. Five numbers do not.

**Independent Test**: after 2 reports with low hand return, the home screen shows a hand
return focus.

**Acceptance Scenarios**:

1. **Given** reports from the last 7 days, **When** the user opens Today, **Then** the app shows
   the weakest area that repeats in the reports as the focus.
2. **Given** no reports in 14 days, **When** the user opens Today, **Then** the app suggests a
   weekly check instead of a focus.

---

### User Story 4 - Generate a workout for a weakness (Priority: P2)

In a report, the user taps "Workout for this". The app generates a short workout (20–30 min)
that targets the main fix, with drills and voice cues that match. The user reviews and starts
it.

**Why this priority**: it closes the loop: analysis → next workout.

**Independent Test**: from a report with a guard weakness, generate a workout. It is valid
and its drills target the guard (for example defense and hand return drills).

**Acceptance Scenarios**:

1. **Given** a report, **When** the user taps "Workout for this", **Then** a valid workout draft
   shows within 60 s.
2. **Given** the draft, **When** the user saves it, **Then** it shows in My workouts with a link
   to the report.

---

### User Story 5 - Self-rating against metrics (Priority: P3)

If the session has a self-rating (feature 001), the report shows it next to the metric scores,
for example "You: guard 4 / 5. Analysis: guard 2 / 10".

**Why this priority**: the gap between feeling and fact is a strong learning signal.

**Independent Test**: rate guard 4 and analyze. The report shows both values.

**Acceptance Scenarios**:

1. **Given** a session with ratings, **When** its report opens, **Then** the report shows each
   rating next to the related metric.

---

### User Story 6 - Report feedback (Priority: P3)

The user marks a moment or the main fix as "Wrong" with an optional comment. The app stores the
feedback for tuning the thresholds.

**Acceptance Scenarios**:

1. **Given** a report moment, **When** the user marks it "Wrong", **Then** the app stores the
   feedback with the metric values of that moment.

### Edge Cases

- The user deletes the video before the analysis. The analysis runs on keypoints and keyframes.
  Timestamp taps show the keyframe.
- The recording is from a partner drill or a bag round. The app analyzes only areas that the
  drill allows (for example no tempo score for a "pivot only" drill) and says so.
- The user is southpaw. Metrics use lead and rear sides from the stance.
- The analysis fails on the server. The app keeps the recording and offers a retry.
- The daily AI limit is reached. The app queues the analysis for the next day or the user
  cancels it.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The app MUST compute or send for computation these metrics from keypoints: guard
  height, hand return after a punch, stance width, balance (head over base), tempo (punches per
  minute).
- **FR-002**: Each metric MUST have a defined formula, a threshold per level and a score from 1
  to 10. The formulas MUST be documented and versioned.
- **FR-003**: The same input and the same metric version MUST give the same scores.
- **FR-004**: The app MUST send only keypoints, up to 10 keyframes and the drill data. The app
  MUST NOT send video.
- **FR-005**: The app MUST ask for consent before the first upload and MUST allow the user to
  withdraw it.
- **FR-006**: Keyframes MUST come from moments where a metric is below its threshold, plus at
  least one neutral frame.
- **FR-007**: The report text MUST only explain faults that the metrics show. Each fault in the
  text MUST link to a metric and a moment.
- **FR-008**: Each report MUST list the metrics, their values, the metric version and the
  recording quality.
- **FR-009**: The report MUST have one main fix with a library link.
- **FR-010**: The app MUST show a focus of the week on Today from reports of the last 7 days.
- **FR-011**: The app MUST generate a valid workout for the main fix on request.
- **FR-012**: Reports MUST be stored on the phone and in the backup. Reports MUST be readable
  with no network.
- **FR-013**: The app MUST show self-ratings next to the related metrics when both exist.
- **FR-014**: The user MUST be able to mark a moment or fix as wrong, with a comment.
- **FR-015**: Metrics MUST use lead and rear sides from the stance.
- **FR-016**: The app MUST NOT score areas that the drill does not test.

### Key Entities

- **Metric definition**: id, name, formula version, thresholds per level, related library token.
- **Analysis**: recording, status, metric version, metric values, scores, moments, keyframe
  references, report text, main fix, created at.
- **Moment**: time, metric, value, threshold, keyframe, description.
- **Focus**: metric, text, library link, source analyses, valid until.
- **Report feedback**: analysis, moment or fix, verdict, comment.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: A report for a 3-minute round is ready in less than 2 minutes in 95% of cases.
- **SC-002**: Two analyses of the same recording give equal scores in 100% of cases.
- **SC-003**: The developer agrees with the main fix in at least 7 of 10 reports.
- **SC-004**: Less than 10% of moments are marked "Wrong" after threshold tuning.
- **SC-005**: Upload size per analysis is less than 10 MB.

## Assumptions

- Phase 0 starts with 5 metrics. Punch type recognition (jab vs cross vs hook) is out of scope.
- Thresholds are tuned on the developer's own recordings and checked by a coach.
- The plan decides if metrics run on the phone or on the server. The constitution default is a
  framework-free metrics module (constitution VI).
- Video analysis of sparring with two people is out of scope.

## Open Questions

- Should the report compare with the library reference motion (developer clips)? Default: not in
  Phase 0. Add after 10+ reference clips exist.
