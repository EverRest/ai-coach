import 'dart:convert';

import 'package:ai_coach/db.dart';
import 'package:ai_coach/session.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:player_engine/player_engine.dart';

Workout workout() => Workout.fromJson({
      'version': 1, 'id': 'w1', 'title': 'W', 'level': 'beginner',
      'self_rating_criteria': ['Balance', 'Guard'],
      'blocks': [
        {'title': 'Get ready', 'segments': [{'kind': 'prep', 'duration_s': 5}]},
        {
          'title': 'Rounds',
          'repeat': 3,
          'rest_between_s': 10,
          'segments': [{'kind': 'work', 'duration_s': 60}],
        },
      ],
    });

SessionDraft draft({int activeMs = 120000, StopReason reason = StopReason.stopped}) => SessionDraft(
      workout: workout(),
      startedAt: DateTime.utc(2026, 12, 6, 10),
      endedAt: DateTime.utc(2026, 12, 6, 10, 3),
      activeMs: activeMs,
      completed: [0, 1, 2, 3],
      skipped: [4],
      stopReason: reason,
    );

void main() {
  late AppDb db;
  setUp(() => db = AppDb(NativeDatabase.memory()));
  tearDown(() => db.close());

  test('a run of one minute or less saves nothing', () async {
    expect(await db.saveSession(draft(activeMs: 30000)), isNull);
    expect(await db.saveSession(draft(activeMs: 60000)), isNull);
    expect(await db.allSessions(), isEmpty);
    expect(await db.saveSession(draft(activeMs: 60001)), isNotNull);
  });

  test('a longer run saves every field', () async {
    final id = (await db.saveSession(draft()))!;
    final s = (await db.session(id))!;
    expect((s.workoutId, s.activeMs, s.stopReason), ('w1', 120000, 'stopped'));
    expect(s.startedAt.isAtSameMomentAs(DateTime.utc(2026, 12, 6, 10)), isTrue);
    expect(s.endedAt.isAtSameMomentAs(DateTime.utc(2026, 12, 6, 10, 3)), isTrue);
    expect(jsonDecode(s.completed), [0, 1, 2, 3]);
    expect(jsonDecode(s.skipped), [4]);
    expect(Workout.fromJson(jsonDecode(s.workoutJson) as Map<String, dynamic>).title, 'W', reason: 'a copy of the workout');
  });

  test('with no input the session has no effort, note or ratings', () async {
    final s = (await db.session((await db.saveSession(draft()))!))!;
    expect((s.effort, s.note, s.ratings), (null, null, '{}'));
  });

  test('stores effort, note and ratings', () async {
    final id = (await db.saveSession(draft()))!;
    await db.updateSession(id, effort: 7, note: 'good', ratings: {'Balance': 4, 'Guard': 2});
    final s = (await db.session(id))!;
    expect((s.effort, s.note), (7, 'good'));
    expect(jsonDecode(s.ratings), {'Balance': 4, 'Guard': 2});
    await db.updateSession(id, effort: null, note: '  ', ratings: {});
    expect((await db.session(id))!.note, isNull, reason: 'blank text is no note');
  });

  test('rejects effort outside 1-10 and ratings outside 1-5', () async {
    final id = (await db.saveSession(draft()))!;
    for (final bad in [0, 11]) {
      expect(() => db.updateSession(id, effort: bad), throwsArgumentError);
    }
    for (final bad in [0, 6]) {
      expect(() => db.updateSession(id, ratings: {'Balance': bad}), throwsArgumentError);
    }
    expect((await db.session(id))!.effort, isNull, reason: 'nothing was stored');
  });

  test('lists the newest session first', () async {
    final a = (await db.saveSession(draft()))!;
    final b = (await db.saveSession(SessionDraft(
      workout: workout(),
      startedAt: DateTime.utc(2026, 12, 7),
      endedAt: DateTime.utc(2026, 12, 7, 0, 3),
      activeMs: 90000,
      completed: const [],
      skipped: const [],
      stopReason: StopReason.finished,
    )))!;
    expect((await db.allSessions()).map((s) => s.id), [b, a]);
  });

  test('counts the rounds of a saved session', () async {
    final s = (await db.session((await db.saveSession(draft()))!))!;
    final stats = SessionStats.of(s);
    expect((stats.workDone, stats.workTotal, stats.skipped), (2, 3, 1));
  });
}
