import 'package:ai_coach/db.dart';
import 'package:ai_coach/services.dart';
import 'package:ai_coach/session.dart';
import 'package:ai_coach/silent_output.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'today_support.dart';

void main() {
  late AppDb db;
  late AppServices services;
  setUp(() {
    db = AppDb(NativeDatabase.memory());
    services = AppServices(db: db, createOutput: SilentOutput.new, programs: [testProgram()]);
  });
  tearDown(() => db.close());

  SessionDraft draft(String workoutId, int activeMs) => SessionDraft(
    workout: testProgram().workouts[workoutId]!,
    startedAt: DateTime.utc(2026, 1, 5),
    endedAt: DateTime.utc(2026, 1, 5, 0, 2),
    activeMs: activeMs,
    completed: const [0],
    skipped: const [],
    stopReason: StopReason.values.first,
  );

  Future<Set<int>> done() async => doneDays((await db.currentEnrollment())!);

  test('a kept session marks its day; an extra one changes nothing', () async {
    await db.setCurrent('t');
    await services.finishRun(draft('t-b', 61000));
    expect(await done(), {2});
    await services.finishRun(draft('t-b', 61000));
    expect(await done(), {2});
  });

  test('a run of one minute or less does not mark the day', () async {
    await db.setCurrent('t');
    expect(await services.finishRun(draft('t-a', 60000)), isNull);
    expect(await done(), isEmpty);
  });

  test('with no current program the session is still saved', () async {
    expect(await services.finishRun(draft('t-a', 61000)), isNotNull);
  });
}
