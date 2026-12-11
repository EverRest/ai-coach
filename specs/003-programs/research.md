# Research: Programs

**Feature**: 003-programs | **Date**: 2026-12-11

## R1. Program file
- **Decision**: One self-contained JSON per program. Workouts are embedded and referenced by id.
- **Rationale**: A program keeps working when the user edits or deletes a copy (edge case).
- **Alternatives**: references to `assets/workouts/` (a change there silently changes a program).

## R2. Where the logic lives
- **Decision**: `player_engine` (`program.dart`, `schedule.dart`).
- **Rationale**: Pure Dart, next to the workout model and validator. A third package adds only
  setup work.

## R3. Week progression
- **Decision**: The week number changes only through the week review, never by the calendar.
  The weekday (Monday = 0) selects today's day inside the current week. The review opens when
  all workout days are done, or when the user selects "Finish week".
- **Rationale**: Spec US3: progress depends on quality. "Finish week" covers missed days.

## R4. Done days
- **Decision**: Store done day indexes in the enrollment. When a session is saved (existing
  rule: longer than 60 s), mark the first not-done day of the current week that has this
  workout id.
- **Rationale**: FR-003 and FR-005. Extra sessions find no open day and do not move the schedule.
- **Alternatives**: derive from `sessions` by date (breaks on "repeat week").

## R5. Editor model
- **Decision**: The editor holds a mutable copy of the workout JSON map. It runs `validate()`
  after each change and shows errors by their JSON path. Total time comes from
  `expand(Workout.fromJson(draft))` when valid.
- **Rationale**: The validator already reports paths. No second, mutable model.
- **Alternatives**: `copyWith` on all engine models (much code, no gain).

## R6. Storage of user workouts
- **Decision**: Table `user_workouts` with the JSON text. A preset edit saves a copy with a new
  id (FR-011). A user copy never replaces a preset.

## R7. Setup suggestion
- **Decision**: Pure function. Drop programs of a harder level. Rank by: equipment the user
  has, sessions per week difference, style match. Show up to 3.
- **Alternatives**: AI generation (feature 004).
