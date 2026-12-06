/// Local database. It is the source of truth for user data (constitution I).
library;

import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:player_engine/player_engine.dart';
import 'package:uuid/uuid.dart';

import 'session.dart';

part 'db.g.dart';

class Settings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}

/// A run of a workout, saved when it ends (data-model.md).
class Sessions extends Table {
  TextColumn get id => text()();
  TextColumn get workoutId => text()();

  /// A copy of the workout as it was run.
  TextColumn get workoutJson => text()();
  DateTimeColumn get startedAt => dateTime()();
  DateTimeColumn get endedAt => dateTime()();
  IntColumn get activeMs => integer()();

  /// JSON lists of timeline indexes.
  TextColumn get completed => text()();
  TextColumn get skipped => text()();
  TextColumn get stopReason => text()();
  IntColumn get effort => integer().nullable()();
  TextColumn get note => text().nullable()();

  /// JSON object: criterion → 1 to 5.
  TextColumn get ratings => text().withDefault(const Constant('{}'))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// A run of this length or shorter is not saved (FR-026).
const minSessionMs = 60000;

/// The one run that is in progress (research R7). Zero or one row.
class SavedRuns extends Table {
  IntColumn get id => integer().withDefault(const Constant(1))();
  TextColumn get workoutJson => text()();
  IntColumn get itemIndex => integer()();
  IntColumn get activeMs => integer()();
  TextColumn get completed => text()();
  TextColumn get skipped => text()();
  DateTimeColumn get startedAt => dateTime()();
  DateTimeColumn get savedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// A saved run older than this is not offered again.
const savedRunMaxAge = Duration(hours: 12);

@DriftDatabase(tables: [Settings, Sessions, SavedRuns])
class AppDb extends _$AppDb implements RunStore {
  AppDb(super.executor);

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        onCreate: (m) => m.createAll(),
        onUpgrade: (m, from, to) async {
          if (from < 2) await m.createTable(sessions);
          if (from < 3) await m.createTable(savedRuns);
        },
      );

  Future<String?> _get(String key) async =>
      (await (select(settings)..where((s) => s.key.equals(key))).getSingleOrNull())?.value;

  Future<void> _set(String key, String value) =>
      into(settings).insertOnConflictUpdate(SettingsCompanion.insert(key: key, value: value));

  Future<Stance> stance() async => Stance.values.byName(await _get('stance') ?? 'orthodox');
  Future<void> setStance(Stance value) => _set('stance', value.name);

  Future<bool> voiceEnabled() async => await _get('voice_enabled') != 'false';
  Future<void> setVoiceEnabled(bool value) => _set('voice_enabled', '$value');

  Future<bool> keepScreenOn() async => await _get('keep_screen_on') != 'false';
  Future<void> setKeepScreenOn(bool value) => _set('keep_screen_on', '$value');

  Future<QuickTimer> quickTimer() async {
    final raw = await _get('quick_timer');
    if (raw == null) return (rounds: 3, workS: 180, restS: 60, prepS: 10, warningS: 10);
    final m = jsonDecode(raw) as Map<String, dynamic>;
    return (
      rounds: m['rounds'] as int,
      workS: m['work_s'] as int,
      restS: m['rest_s'] as int,
      prepS: m['prep_s'] as int,
      warningS: m['warning_s'] as int,
    );
  }

  Future<void> setQuickTimer(QuickTimer t) => _set(
        'quick_timer',
        jsonEncode({
          'rounds': t.rounds,
          'work_s': t.workS,
          'rest_s': t.restS,
          'prep_s': t.prepS,
          'warning_s': t.warningS,
        }),
      );

  /// Returns the new id, or null if the run was too short to keep.
  Future<String?> saveSession(SessionDraft d) async {
    if (d.activeMs <= minSessionMs) return null;
    final id = const Uuid().v4();
    await into(sessions).insert(SessionsCompanion.insert(
      id: id,
      workoutId: d.workout.id,
      workoutJson: jsonEncode(d.workout.toJson()),
      startedAt: d.startedAt.toUtc(),
      endedAt: d.endedAt.toUtc(),
      activeMs: d.activeMs,
      completed: jsonEncode(d.completed),
      skipped: jsonEncode(d.skipped),
      stopReason: d.stopReason.name,
    ));
    return id;
  }

  /// Effort is 1 to 10 and each rating is 1 to 5. Nothing is stored if one is outside.
  Future<void> updateSession(String id, {int? effort, String? note, Map<String, int> ratings = const {}}) async {
    if (effort != null && (effort < 1 || effort > 10)) throw ArgumentError.value(effort, 'effort', 'must be 1 to 10');
    for (final e in ratings.entries) {
      if (e.value < 1 || e.value > 5) throw ArgumentError.value(e.value, e.key, 'must be 1 to 5');
    }
    await (update(sessions)..where((s) => s.id.equals(id))).write(SessionsCompanion(
      effort: Value(effort),
      note: Value(note == null || note.trim().isEmpty ? null : note.trim()),
      ratings: Value(jsonEncode(ratings)),
    ));
  }

  Future<Session?> session(String id) =>
      (select(sessions)..where((s) => s.id.equals(id))).getSingleOrNull();

  /// Newest first.
  Future<List<Session>> allSessions() => (select(sessions)..orderBy([(s) => OrderingTerm.desc(s.startedAt)])).get();

  @override
  Future<void> saveRun(RunState r) => into(savedRuns).insertOnConflictUpdate(SavedRunsCompanion.insert(
        id: const Value(1),
        workoutJson: jsonEncode(r.workout.toJson()),
        itemIndex: r.itemIndex,
        activeMs: r.activeMs,
        completed: jsonEncode(r.completed),
        skipped: jsonEncode(r.skipped),
        startedAt: r.startedAt.toUtc(),
        savedAt: DateTime.now().toUtc(),
      ));

  @override
  Future<void> clearRun() => delete(savedRuns).go();

  /// The saved run, or null if there is none or it is too old (then it is deleted).
  Future<RunState?> loadRun({DateTime? now}) async {
    final row = await select(savedRuns).getSingleOrNull();
    if (row == null) return null;
    if ((now ?? DateTime.now()).difference(row.savedAt) > savedRunMaxAge) {
      await clearRun();
      return null;
    }
    return RunState(
      workout: Workout.fromJson(jsonDecode(row.workoutJson) as Map<String, dynamic>),
      itemIndex: row.itemIndex,
      activeMs: row.activeMs,
      completed: (jsonDecode(row.completed) as List<dynamic>).cast<int>().toList(),
      skipped: (jsonDecode(row.skipped) as List<dynamic>).cast<int>().toList(),
      startedAt: row.startedAt,
    );
  }
}
