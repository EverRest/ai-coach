import 'dart:convert';

import 'package:ai_coach/db.dart';
import 'package:ai_coach/main.dart';
import 'package:ai_coach/services.dart';
import 'package:ai_coach/silent_output.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:player_engine/player_engine.dart';

import 'today_support.dart';

Program _twoWeeks() {
  final one = testProgram();
  return Program(
    id: one.id,
    title: one.title,
    author: one.author,
    description: one.description,
    level: one.level,
    goal: one.goal,
    workouts: one.workouts,
    weeks: [
      Week(focus: 'First', criteria: const ['Balance', 'Guard'], days: one.weeks.single.days),
      Week(focus: 'Second', days: one.weeks.single.days),
    ],
  );
}

void main() {
  late AppDb db;
  setUp(() => db = AppDb(NativeDatabase.memory()));
  tearDown(() => db.close());

  Future<void> settle(WidgetTester tester) async {
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
    await tester.pumpAndSettle();
  }

  Future<void> open(WidgetTester tester, {required Set<int> done}) async {
    await tester.runAsync(() async {
      await db.setCurrent('t');
      await db.saveEnrollment((await db.currentEnrollment())!.copyWith(done: jsonEncode(done.toList())));
    });
    await tester.pumpWidget(
      App(AppServices(db: db, createOutput: SilentOutput.new, programs: [_twoWeeks()], weekday: () => 6)),
    );
    await settle(tester);
  }

  Future<void> tap(WidgetTester tester, String text) async {
    await tester.tap(find.text(text));
    await settle(tester);
  }

  testWidgets('all criteria checked: the next week starts', (tester) async {
    await open(tester, done: {0, 2});
    await tap(tester, 'Review week');
    await tap(tester, 'Balance');
    await tap(tester, 'Guard');
    expect(find.text('Repeat week'), findsNothing);
    await tap(tester, 'Start week 2');
    expect(find.text('Week 2 of 2'), findsOneWidget);
    final e = (await db.currentEnrollment())!;
    expect((e.week, e.done, e.criteria), (1, '[]', '{"0":[0,1]}'));
  });

  testWidgets('an unchecked criterion offers repeat or continue', (tester) async {
    await open(tester, done: {0, 2});
    await tap(tester, 'Review week');
    await tap(tester, 'Balance');
    expect(find.text('Continue anyway'), findsOneWidget);
    await tap(tester, 'Repeat week');
    expect(find.text('Week 1 of 2'), findsOneWidget);
    expect((await db.currentEnrollment())!.done, '[]');
  });

  testWidgets('finish week early, then complete the program', (tester) async {
    await open(tester, done: {});
    await tap(tester, 'Finish week');
    await tap(tester, 'Continue anyway');
    await tap(tester, 'Finish week');
    await tap(tester, 'Finish program');
    expect(find.text('Program complete'), findsOneWidget);
    expect((await db.currentEnrollment())!.completedAt, isNotNull);
  });
}
