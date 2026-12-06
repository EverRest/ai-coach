/// A finished or stopped run of a workout.
library;

import 'dart:convert';

import 'package:player_engine/player_engine.dart';

import 'db.dart';

enum StopReason { finished, stopped }

/// Where a run is. Saved while the workout runs, so a closed app can offer to continue.
class RunState {
  RunState({
    required this.workout,
    required this.itemIndex,
    required this.activeMs,
    required this.completed,
    required this.skipped,
    required this.startedAt,
  });

  final Workout workout;

  /// The run continues at the start of this timeline item.
  final int itemIndex;
  final int activeMs;
  final List<int> completed;
  final List<int> skipped;
  final DateTime startedAt;
}

/// Where the controller saves its position.
abstract interface class RunStore {
  Future<void> saveRun(RunState state);
  Future<void> clearRun();
}

/// What the app knows when a run ends. The database turns it into a [Session] row.
class SessionDraft {
  SessionDraft({
    required this.workout,
    required this.startedAt,
    required this.endedAt,
    required this.activeMs,
    required this.completed,
    required this.skipped,
    required this.stopReason,
  });

  final Workout workout;
  final DateTime startedAt;
  final DateTime endedAt;
  final int activeMs;

  /// Timeline indexes.
  final List<int> completed;
  final List<int> skipped;
  final StopReason stopReason;
}

/// Counts for the summary, from the stored copy of the workout.
class SessionStats {
  SessionStats(this.workDone, this.workTotal, this.skipped);

  factory SessionStats.of(Session s) {
    final items = expand(Workout.fromJson(jsonDecode(s.workoutJson) as Map<String, dynamic>)).items;
    final done = (jsonDecode(s.completed) as List<dynamic>).cast<int>();
    return SessionStats(
      done.where((i) => items[i].segment.kind == SegmentKind.work).length,
      items.where((i) => i.segment.kind == SegmentKind.work).length,
      (jsonDecode(s.skipped) as List<dynamic>).length,
    );
  }

  final int workDone;
  final int workTotal;
  final int skipped;
}
