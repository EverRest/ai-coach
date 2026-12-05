# Feature Specification: Movement Library

**Feature Branch**: `002-movement-library`

**Created**: 2026-12-05

**Status**: Draft

**Input**: User description: "A library of boxing moves: stance, punches, defense, footwork,
pivots, shifts, feints and combinations. Each item has step-by-step instructions, what to
feel, common mistakes, nuances, self-checks, safety notes, variants and related combinations.
Text adapts to the stance. Video is the developer's own clips, mirrored for southpaw.
'Train this' starts a short workout for the item. The user marks mastery per item."

## User Scenarios & Testing *(mandatory)*

### User Story 1 - Learn a move (Priority: P1)

The user opens the library, selects a category (for example "Pivots and shifts") and opens an
item (for example "Lead-foot pivot 45°"). The item shows numbered steps, what the user must
feel, common mistakes, nuances, a self-check, safety notes, variants and related
combinations. If a clip exists, the clip plays in a loop, with a slow-motion option.

**Why this priority**: explanations of the basic moves are a must-have for the user. The
library is also the vocabulary that the player, programs and AI reports link to.

**Independent Test**: open "Lead-foot pivot 45°" with no network. All text sections show.
The clip plays if it exists.

**Acceptance Scenarios**:

1. **Given** the library, **When** the user opens a category, **Then** the app lists its items
   with name and a one-line summary.
2. **Given** an item with a clip, **When** the item opens, **Then** the clip plays in a loop
   with no sound, and the user can switch to 0.5× speed.
3. **Given** an item with no clip, **When** the item opens, **Then** the app shows the text
   only, with no error and no empty media area.
4. **Given** the user's stance is southpaw, **When** the item opens, **Then** the text says
   "right" for lead and "left" for rear, and the clip plays mirrored.

---

### User Story 2 - Find a move from anywhere (Priority: P1)

The user sees a token in a workout or a combination (for example `1-2-pivot_lead_45-3`). The
user taps a token and the library item opens. The user can also search the library by name.

**Why this priority**: the user meets unknown moves during training plans. One tap to the
explanation keeps the user on track.

**Independent Test**: in the workout detail, tap "pivot" in a combination chip. The pivot
item opens.

**Acceptance Scenarios**:

1. **Given** a combination chip in a workout or the player (paused), **When** the user taps a
   token, **Then** the item for that token opens.
2. **Given** the library search, **When** the user types "slip", **Then** the app shows all
   items with "slip" in the name or the aliases.

---

### User Story 3 - Train this move (Priority: P2)

On an item, the user taps "Train this". The app builds a short workout for the item and opens
the player. Example: 3 rounds × 2 min shadowboxing; round 1 the move alone, slow; round 2 the
move in its related combinations by voice; round 3 free use of the move.

**Why this priority**: the shortest path from reading to doing. It reuses the player.

**Independent Test**: tap "Train this" on "Jab". A valid 3-round workout opens in the player
with voice calls of jab-based combinations.

**Acceptance Scenarios**:

1. **Given** an item, **When** the user taps "Train this", **Then** the app builds a valid
   workout and shows it before the start.
2. **Given** an item with no related combinations, **When** the user taps "Train this",
   **Then** round 2 calls the move alone.

---

### User Story 4 - Track mastery (Priority: P2)

The user marks each item as "learning", "stable" or "mastered". The library shows the status
on each item and the count per category ("Pivots: 3 / 8 mastered").

**Why this priority**: the developer's own programs use a mastery checklist and advance
criteria. Status also guides later AI suggestions.

**Independent Test**: mark "Pivot 45°" as stable. The status shows in the list and in the
category count.

**Acceptance Scenarios**:

1. **Given** an item, **When** the user sets the status, **Then** the app stores it on the
   device and shows it in the list.
2. **Given** a category, **When** the list opens, **Then** the header shows the mastered count.

---

### User Story 5 - Content pipeline for the developer (Priority: P3)

The developer adds and edits library items as files. A check confirms that each vocabulary
token has an item, each item token exists in the vocabulary, each related combination is
valid, and each clip file exists. The developer exports a shot list: one line per item that
has no clip.

**Why this priority**: about 70 items and their clips come from one person. A check stops
broken links.

**Independent Test**: delete a clip file and run the check. The check names the missing clip.

**Acceptance Scenarios**:

1. **Given** the content files, **When** the developer runs the check, **Then** the check
   lists every broken link and exits with a failure.
2. **Given** items with no clips, **When** the developer exports the shot list, **Then** the
   list shows the token, the name, the angles needed (front, side) and the length (5–10 s).

### Edge Cases

- A token in a workout has no library item. The chip shows the token text and is not a link.
- A clip file is damaged. The item shows the text only and logs the error.
- The user changes the stance while an item is open. The text and the mirror update at once.
- Rhythm commands (`pause`, `burst`) have no library item. They are voice-only.

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: The library MUST contain one item for each non-rhythm token in the vocabulary.
- **FR-002**: Categories MUST be: stance and guard, punches, defense, footwork, pivots and
  shifts, feints, combinations.
- **FR-003**: Each item MUST have: token, name, category, summary, steps. Each item MAY have:
  feel, mistakes, nuances, self-check, safety, variants, related combinations, aliases, clips.
- **FR-004**: Item text MUST use `{lead}` and `{rear}` placeholders for sides. The app MUST
  resolve them from the user's stance.
- **FR-005**: Clips MUST be recorded in orthodox stance. The app MUST mirror clips for
  southpaw.
- **FR-006**: Clips MUST loop with no sound and MUST support 0.5× speed.
- **FR-007**: The library MUST work with no network. Text MUST be bundled with the app.
- **FR-008**: The app MUST link every token chip in workouts and combinations to its item.
- **FR-009**: The app MUST provide search by name and aliases.
- **FR-010**: "Train this" MUST build a valid workout (feature 001 schema) of 3 rounds × 2 min
  with 30 s rest and open it in the player.
- **FR-011**: The user MUST be able to set a mastery status per item. The app MUST store it on
  the device.
- **FR-012**: The library MUST show the mastered count per category.
- **FR-013**: A content check MUST validate tokens, related combinations and clip files.
- **FR-014**: The developer MUST be able to export a shot list of items with no clip.
- **FR-015**: All library text MUST be original (constitution X) and localizable, default
  `en`, written in plain, short sentences.
- **FR-016**: Combination items MUST show their tokens as chips that link to the move items.

### Key Entities

- **Library item**: token, category, name, aliases, summary, steps, feel, mistakes, nuances,
  self-check, safety, variants (tokens), related combinations, clips (front, side).
- **Mastery status**: token, status (learning, stable, mastered), changed at.
- **Shot list entry**: token, name, angles, target length.

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: 100% of non-rhythm tokens have an item with steps and at least 2 mistakes.
- **SC-002**: The user reaches any item in 3 taps or fewer from the home screen, or 1 tap
  from a token chip.
- **SC-003**: An item opens in less than 300 ms with no network.
- **SC-004**: A boxing coach reviews all items. Fewer than 10% need a content change after
  the first review round.
- **SC-005**: The content check finds 0 broken links before each release.

## Assumptions

- The developer writes items with AI help and reviews them. Books are reference only.
- Clips come later than text. The library ships with text only and gets clips over time.
- Clips are short (5–10 s) and small enough to bundle or to download once and cache. The plan
  decides bundle or download.
- Reference keypoints from clips for AI comparison come in features 005 and 006.

## Open Questions

- Does the user want a "drill of the day" card from the library on the home screen? Default:
  no, until programs exist.
