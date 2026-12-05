/// Local database. It is the source of truth for user data (constitution I).
library;

import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:player_engine/player_engine.dart';

part 'db.g.dart';

class Settings extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}

@DriftDatabase(tables: [Settings])
class AppDb extends _$AppDb {
  AppDb(super.executor);

  @override
  int get schemaVersion => 1;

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
}
