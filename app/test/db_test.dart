import 'package:ai_coach/db.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:player_engine/player_engine.dart';

void main() {
  late AppDb db;
  setUp(() => db = AppDb(NativeDatabase.memory()));
  tearDown(() => db.close());

  test('returns the defaults', () async {
    expect(await db.stance(), Stance.orthodox);
    expect(await db.voiceEnabled(), isTrue);
    expect(await db.keepScreenOn(), isTrue);
    expect(await db.quickTimer(), (rounds: 3, workS: 180, restS: 60, prepS: 10, warningS: 10));
  });

  test('stores each setting', () async {
    await db.setStance(Stance.southpaw);
    await db.setVoiceEnabled(false);
    await db.setKeepScreenOn(false);
    const timer = (rounds: 12, workS: 120, restS: 30, prepS: 0, warningS: 5);
    await db.setQuickTimer(timer);
    await db.setQuickTimer(timer); // a second write replaces the first

    expect(await db.stance(), Stance.southpaw);
    expect(await db.voiceEnabled(), isFalse);
    expect(await db.keepScreenOn(), isFalse);
    expect(await db.quickTimer(), timer);
  });

  test('stores, replaces and clears mastery', () async {
    expect(await db.allMastery(), isEmpty);
    await db.setMastery('pivot_lead_45', 'learning');
    await db.setMastery('pivot_lead_45', 'stable');
    await db.setMastery('1', 'mastered');
    expect(await db.allMastery(), {'pivot_lead_45': 'stable', '1': 'mastered'});
    await db.setMastery('1', null);
    expect(await db.allMastery(), {'pivot_lead_45': 'stable'});
  });

  test('rejects an unknown mastery status', () async {
    expect(() => db.setMastery('1', 'expert'), throwsArgumentError);
  });

  test('keeps one current program and the progress of the old one', () async {
    expect(await db.currentEnrollment(), isNull);
    await db.setCurrent('a');
    await db.saveEnrollment((await db.currentEnrollment())!.copyWith(week: 2, done: '[0]'));
    await db.setCurrent('b');

    final now = (await db.currentEnrollment())!;
    expect((now.programId, now.week, now.done), ('b', 0, '[]'));
    final old = await (db.select(db.enrollments)..where((e) => e.programId.equals('a'))).getSingle();
    expect((old.current, old.week, old.done), (false, 2, '[0]'));
  });

  test('stores the setup answers', () async {
    expect(await db.profile(), isNull);
    expect(await db.setupDone(), isFalse);
    await db.setProfile(
      const Profile(level: Level.advanced, equipment: {Equipment.bag, Equipment.rope}, sessionsPerWeek: 4),
    );
    final p = (await db.profile())!;
    expect((p.level, p.sessionsPerWeek, p.style), (Level.advanced, 4, null));
    expect(p.equipment, {Equipment.bag, Equipment.rope});
    await db.setSetupDone();
    expect(await db.setupDone(), isTrue);
  });

  test('saves, updates and deletes user workouts', () async {
    await db.saveUserWorkout({'id': 'u1', 'title': 'a'}, source: 'copy', copiedFrom: 'preset');
    await db.saveUserWorkout({'id': 'u1', 'title': 'b'});
    expect((await db.myWorkouts()).single['title'], 'b');
    final row = await db.select(db.userWorkouts).getSingle();
    expect((row.source, row.copiedFrom), ('copy', 'preset'));
    await db.deleteUserWorkout('u1');
    expect(await db.myWorkouts(), isEmpty);
  });
}
