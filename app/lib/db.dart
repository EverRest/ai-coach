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

Set<int> doneDays(Enrollment e) => {for (final d in jsonDecode(e.done) as List<dynamic>) d as int};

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

/// Mastery of one library item. A row exists only while a status is set.
class Mastery extends Table {
  TextColumn get token => text()();

  /// `learning`, `stable` or `mastered`.
  TextColumn get status => text()();
  DateTimeColumn get changedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {token};
}

/// Progress in one program (specs/003 data-model.md). At most one row is current.
class Enrollments extends Table {
  TextColumn get programId => text()();
  BoolColumn get current => boolean()();
  DateTimeColumn get startedAt => dateTime()();

  /// 0-based.
  IntColumn get week => integer().withDefault(const Constant(0))();

  /// JSON list of done day indexes of this week.
  TextColumn get done => text().withDefault(const Constant('[]'))();

  /// JSON object: week → checked criteria.
  TextColumn get criteria => text().withDefault(const Constant('{}'))();
  DateTimeColumn get completedAt => dateTime().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {programId};
}

/// A workout that the user owns (specs/003 data-model.md). Presets are assets and are not here.
class UserWorkouts extends Table {
  TextColumn get id => text()();
  TextColumn get json => text()();

  /// `copy`, `created` or `import`.
  TextColumn get source => text()();
  TextColumn get copiedFrom => text().nullable()();
  DateTimeColumn get updatedAt => dateTime()();

  /// For an import: the start of the text, or `photo:<file name>` (schema 7).
  TextColumn get sourceRef => text().nullable()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

const masteryStatuses = ['learning', 'stable', 'mastered'];

/// A saved run older than this is not offered again.
const savedRunMaxAge = Duration(hours: 12);

@DriftDatabase(tables: [Settings, Sessions, SavedRuns, Mastery, Enrollments, UserWorkouts])
class AppDb extends _$AppDb implements RunStore {
  AppDb(super.executor);

  @override
  int get schemaVersion => 7;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      if (from < 2) await m.createTable(sessions);
      if (from < 3) await m.createTable(savedRuns);
      if (from < 4) await m.createTable(mastery);
          if (from < 5) await m.createTable(enrollments);
          if (from < 6) await m.createTable(userWorkouts);
          // A table that this upgrade created has the column already.
          if (from == 6) await m.addColumn(userWorkouts, userWorkouts.sourceRef);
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
    jsonEncode({'rounds': t.rounds, 'work_s': t.workS, 'rest_s': t.restS, 'prep_s': t.prepS, 'warning_s': t.warningS}),
  );

  /// Inserts or replaces the workout with the id inside [json]. The first source and origin stay.
  Future<void> saveUserWorkout(
    Map<String, dynamic> json, {
    String source = 'created',
    String? copiedFrom,
    String? sourceRef,
  }) =>
      into(userWorkouts).insert(
        UserWorkoutsCompanion.insert(
          id: json['id'] as String,
          json: jsonEncode(json),
          source: source,
          copiedFrom: Value(copiedFrom),
          sourceRef: Value(sourceRef),
          updatedAt: DateTime.now().toUtc(),
        ),
        onConflict: DoUpdate(
          (_) => UserWorkoutsCompanion(json: Value(jsonEncode(json)), updatedAt: Value(DateTime.now().toUtc())),
        ),
      );

  /// Newest first.
  Future<List<Map<String, dynamic>>> myWorkouts() async => [
        for (final r in await (select(userWorkouts)..orderBy([(w) => OrderingTerm.desc(w.updatedAt)])).get())
          jsonDecode(r.json) as Map<String, dynamic>,
      ];

  /// Returns the name of a photo that no workout uses now.
  Future<String?> deleteUserWorkout(String id) => transaction(() async {
    final row = await (select(userWorkouts)..where((w) => w.id.equals(id))).getSingleOrNull();
    await (delete(userWorkouts)..where((w) => w.id.equals(id))).go();
    final ref = row?.sourceRef;
    if (ref == null || !ref.startsWith('photo:')) return null;
    final used = await (select(userWorkouts)..where((w) => w.sourceRef.equals(ref))).get();
    return used.isEmpty ? ref.substring('photo:'.length) : null;
  });

  /// The import server (feature 004).
  Future<({String url, String token})> server() async =>
      (url: await _get('server_url') ?? '', token: await _get('server_token') ?? '');

  Future<void> setServer(String url, String token) async {
    await _set('server_url', url);
    await _set('server_token', token);
  }

  Future<bool> setupDone() async => await _get('setup_done') == 'true';
  Future<void> setSetupDone() => _set('setup_done', 'true');

  /// The setup answers, or null if the user skipped them.
  Future<Profile?> profile() async {
    final raw = await _get('profile');
    if (raw == null) return null;
    final m = jsonDecode(raw) as Map<String, dynamic>;
    return Profile(
      level: Level.values.byName(m['level'] as String),
      equipment: {for (final e in m['equipment'] as List<dynamic>) Equipment.values.byName(e as String)},
      sessionsPerWeek: m['sessions_per_week'] as int,
      style: m['style'] as String?,
    );
  }

  Future<void> setProfile(Profile p) => _set(
        'profile',
        jsonEncode({
          'level': p.level.name,
          'equipment': [for (final e in p.equipment) e.name],
          'sessions_per_week': p.sessionsPerWeek,
          'style': p.style,
        }),
      );

  /// Starts [programId] at its first week. The previous program keeps its progress.
  Future<void> setCurrent(String programId) => transaction(() async {
        await update(enrollments).write(const EnrollmentsCompanion(current: Value(false)));
        await into(enrollments).insertOnConflictUpdate(
          Enrollment(
            programId: programId,
            current: true,
            startedAt: DateTime.now().toUtc(),
            week: 0,
            done: '[]',
            criteria: '{}',
          ),
        );
      });

  Future<Enrollment?> currentEnrollment() =>
      (select(enrollments)..where((e) => e.current.equals(true))).getSingleOrNull();

  Future<void> saveEnrollment(Enrollment e) => into(enrollments).insertOnConflictUpdate(e);

  /// Sets the status of [token]; null clears it.
  Future<void> setMastery(String token, String? status) async {
    if (status == null) {
      await (delete(mastery)..where((m) => m.token.equals(token))).go();
      return;
    }
    if (!masteryStatuses.contains(status)) throw ArgumentError.value(status, 'status');
    await into(
      mastery,
    ).insertOnConflictUpdate(MasteryCompanion.insert(token: token, status: status, changedAt: DateTime.now().toUtc()));
  }

  /// Token → status.
  Future<Map<String, String>> allMastery() async => {for (final r in await select(mastery).get()) r.token: r.status};

  /// Returns the new id, or null if the run was too short to keep.
  Future<String?> saveSession(SessionDraft d) async {
    if (d.activeMs <= minSessionMs) return null;
    final id = const Uuid().v4();
    await into(sessions).insert(
      SessionsCompanion.insert(
        id: id,
        workoutId: d.workout.id,
        workoutJson: jsonEncode(d.workout.toJson()),
        startedAt: d.startedAt.toUtc(),
        endedAt: d.endedAt.toUtc(),
        activeMs: d.activeMs,
        completed: jsonEncode(d.completed),
        skipped: jsonEncode(d.skipped),
        stopReason: d.stopReason.name,
      ),
    );
    return id;
  }

  /// Effort is 1 to 10 and each rating is 1 to 5. Nothing is stored if one is outside.
  Future<void> updateSession(String id, {int? effort, String? note, Map<String, int> ratings = const {}}) async {
    if (effort != null && (effort < 1 || effort > 10)) throw ArgumentError.value(effort, 'effort', 'must be 1 to 10');
    for (final e in ratings.entries) {
      if (e.value < 1 || e.value > 5) throw ArgumentError.value(e.value, e.key, 'must be 1 to 5');
    }
    await (update(sessions)..where((s) => s.id.equals(id))).write(
      SessionsCompanion(
        effort: Value(effort),
        note: Value(note == null || note.trim().isEmpty ? null : note.trim()),
        ratings: Value(jsonEncode(ratings)),
      ),
    );
  }

  Future<Session?> session(String id) => (select(sessions)..where((s) => s.id.equals(id))).getSingleOrNull();

  /// Newest first.
  Future<List<Session>> allSessions() => (select(sessions)..orderBy([(s) => OrderingTerm.desc(s.startedAt)])).get();

  @override
  Future<void> saveRun(RunState r) => into(savedRuns).insertOnConflictUpdate(
    SavedRunsCompanion.insert(
      id: const Value(1),
      workoutJson: jsonEncode(r.workout.toJson()),
      itemIndex: r.itemIndex,
      activeMs: r.activeMs,
      completed: jsonEncode(r.completed),
      skipped: jsonEncode(r.skipped),
      startedAt: r.startedAt.toUtc(),
      savedAt: DateTime.now().toUtc(),
    ),
  );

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
