# Feature Specification: Round Recording

**Feature Branch**: `005-round-recording`

**Created**: 2026-12-05

**Status**: Draft

**Input**: User description: "Record a round from the player. A setup guide helps place the
phone so the full body is in frame. The recording is in sync with the timer. Body pose is
extracted on the phone. Video stays on the phone. A weekly check protocol: 3 × 3 min
shadowboxing with the same setup. The developer also uses recording to make library clips."

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Record a round in the player (Priority: P1)

During a workout, the user taps "Record next round". Before the next work segment, the app
shows the camera with a frame guide. When the full body is in frame, the guide turns green.
The recording starts and stops with the work segment. The workout continues as normal.

**Why this priority**: the recording is the input for AI analysis, the core of the product.

**Independent Test**: in a 3-round workout, tap "Record next round" in round 1. Round 2 is
recorded from its start to its end. Signals and voice stay on time.

**Acceptance Scenarios**:

1. **Given** a running workout, **When** the user taps "Record next round", **Then** the app
   records the next work segment from start to end.
2. **Given** the camera view, **When** the body is not fully in frame, **Then** the guide is
   red and says what to fix ("Move back", "Feet not visible").
3. **Given** a recording, **When** it ends, **Then** the recording stores its link to the
   session, the segment and the drill.
4. **Given** a recording runs, **When** a timer signal is due, **Then** the signal is on time
   (feature 001 SC-002).

---

### User Story 2 - Extract pose on the phone (Priority: P1)

After a recording, the app extracts body keypoints for each frame on the phone. The app
stores the keypoints with the video. The app also picks keyframes (still images) for later
analysis. No data leaves the phone in this feature.

**Why this priority**: keypoints make analysis cheap, fast and private (constitution VII).

**Independent Test**: record a 3-minute round. After the workout, the recording shows
"Ready for analysis" and the keypoint file covers at least 90% of frames.

**Acceptance Scenarios**:

1. **Given** a finished recording, **When** extraction ends, **Then** the recording status is
   "Ready for analysis" with the share of frames that have a body.
2. **Given** the body is visible in less than 70% of frames, **When** extraction ends, **Then**
   the status is "Low quality" with the reason.
3. **Given** extraction runs, **When** the user starts another workout, **Then** the workout
   has priority. Extraction continues later.

---

### User Story 3 - Weekly technique check (Priority: P2)

The user starts "Weekly check": a fixed workout of 3 × 3 min shadowboxing with 1 min rest.
The app records all 3 rounds. Before the first round, the app shows the setup: same place,
same distance (about 3 m), phone at hip height, landscape, side or front angle as last time.

**Why this priority**: only recordings with the same setup give comparable progress numbers.

**Independent Test**: run the weekly check. 3 recordings exist, marked "weekly check", with
the setup data.

**Acceptance Scenarios**:

1. **Given** the weekly check, **When** it starts, **Then** the app shows the setup guide and a
   photo of last week's frame for comparison.
2. **Given** the check ends, **When** the user opens recordings, **Then** the 3 recordings show
   as one check with the date.

---

### User Story 4 - Manage recordings (Priority: P2)

The user lists recordings by date, plays a video with the timer overlay, deletes one or all
recordings, and sees the storage use. The app can keep keypoints and delete the video to save
space.

**Why this priority**: video fills the phone fast. The user must control it.

**Independent Test**: delete the video of one recording and keep its keypoints. Storage use
goes down. The recording still shows "Ready for analysis".

**Acceptance Scenarios**:

1. **Given** the recordings list, **When** it opens, **Then** each item shows date, workout,
   segment, length, size and status.
2. **Given** a recording, **When** the user deletes only the video, **Then** keypoints and
   keyframes stay.
3. **Given** free storage is less than 1 GB, **When** the user starts a recording, **Then** the
   app warns before the start.

---

### User Story 5 - Record library clips (Priority: P3)

The developer selects a library item and records a reference clip (front or side). The app
trims it to 5–10 s, marks it as the item's clip and stores its keypoints as the reference
motion.

**Why this priority**: the same pipeline produces the library media (feature 002) and the
reference motion for later AI comparison.

**Independent Test**: record a "Jab" front clip. The library item plays the new clip.

**Acceptance Scenarios**:

1. **Given** a library item, **When** the developer records and trims a clip, **Then** the item
   shows the clip and the shot list no longer lists that angle.

### Edge Cases

- The camera permission is denied. The app explains why it needs it and links to settings.
  The workout runs with no recording.
- The phone falls or moves during the recording. The quality check marks the frames with no
  body. The recording stays.
- The room is dark. The guide warns "Low light" before the start.
- The phone gets hot. The app stops the recording and saves what it has. The workout continues.
- A phone call interrupts. The workout pauses (feature 001). The recording stops and saves.
- Two people are in frame. The app tracks the largest person and warns.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The player MUST offer "Record next round" during a workout.
- **FR-002**: The recording MUST start at the start of a work segment and stop at its end.
- **FR-003**: The app MUST show a framing guide that checks full body, light and distance before
  the recording.
- **FR-004**: Recording MUST NOT delay timer signals or voice cues.
- **FR-005**: The app MUST extract body keypoints per frame on the phone and store them with the
  recording.
- **FR-006**: The app MUST compute a quality score (share of frames with a full body) and mark
  low-quality recordings with a reason.
- **FR-007**: The app MUST select keyframes for later analysis and store them on the phone.
- **FR-008**: Video, keypoints and keyframes MUST stay on the phone in this feature.
- **FR-009**: The app MUST provide a "Weekly check" workout: 3 × 3 min shadowboxing, 1 min rest,
  all rounds recorded, with a setup guide.
- **FR-010**: The app MUST store the setup data of each weekly check (orientation, angle,
  distance estimate) and show the last frame for comparison.
- **FR-011**: The user MUST be able to list, play, delete a recording, delete only its video, and
  see storage use.
- **FR-012**: The app MUST warn when free storage is less than 1 GB.
- **FR-013**: The developer MUST be able to record, trim and assign a reference clip to a library
  item, with its keypoints.
- **FR-014**: Recording MUST work with no network.

### Key Entities

- **Recording**: session, timeline segment, drill, kind (round, weekly check, library clip),
  video file, keypoint file, keyframes, quality score, quality reasons, setup data, status
  (recording, extracting, ready, low quality, failed), size.
- **Weekly check**: date, 3 recordings, setup data.
- **Keypoint frame**: time offset, body points with confidence.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: In good conditions (daylight, 3 m, full body), 95% of frames have a full body.
- **SC-002**: Pose extraction of a 3-minute round finishes in less than 3 minutes on a phone
  from 2022 or newer.
- **SC-003**: Timer signals stay within 100 ms during recording.
- **SC-004**: A 3-minute recording uses less than 300 MB of storage with video, and less than
  5 MB with keypoints only.
- **SC-005**: The developer completes 4 weekly checks in a row with the same setup and no
  failed recording.

## Assumptions

- Pose is extracted after the recording, not live. Live analysis is a later feature.
- One person trains alone in front of the phone. Partner work is not analyzed.
- The research spike of feature 001 decides if the camera can stream frames during recording.
  If not, extraction reads the saved video.

## Open Questions

- Default angle for the weekly check: front or side? Default: front (guard and hand return are
  easier to measure from the front).
