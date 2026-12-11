import 'package:ai_coach/db.dart';
import 'package:ai_coach/main.dart';
import 'package:ai_coach/services.dart';
import 'package:ai_coach/silent_output.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import 'today_support.dart';

void main() {
  late AppDb db;
  setUp(() => db = AppDb(NativeDatabase.memory()));
  tearDown(() => db.close());

  Future<void> settle(WidgetTester tester) async {
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
    await tester.pumpAndSettle();
  }

  Future<void> open(WidgetTester tester, {required int weekday, Set<int>? done}) async {
    if (done != null) {
      await tester.runAsync(() async {
        await db.setCurrent('t');
        await db.saveEnrollment((await db.currentEnrollment())!.copyWith(done: done.toList().toString()));
      });
    }
    await tester.pumpWidget(
      App(AppServices(db: db, createOutput: SilentOutput.new, programs: [testProgram()], weekday: () => weekday)),
    );
    await settle(tester);
  }

  testWidgets('no program: quick timer and a link to choose one', (tester) async {
    await open(tester, weekday: 0);
    expect(find.text('Quick timer'), findsOneWidget);
    await tester.tap(find.text('Choose a program'));
    await settle(tester);
    await tester.tap(find.text('Test program'));
    await settle(tester);
    await tester.tap(find.text('Set as current'));
    await settle(tester);
    expect(find.text('Week 1 of 1'), findsOneWidget);
    expect(find.text('Jab day'), findsOneWidget);
  });

  testWidgets('a workout day shows the week, the focus and a start button', (tester) async {
    await open(tester, weekday: 0, done: {});
    expect(find.text('Week 1 of 1'), findsOneWidget);
    expect(find.text('Keep your balance'), findsOneWidget);
    expect(find.text('Jab day'), findsOneWidget);
    expect(find.text('Start'), findsOneWidget);
  });

  testWidgets('a rest day says so; a done day says done', (tester) async {
    await open(tester, weekday: 1, done: {0});
    expect(find.text('Rest day'), findsOneWidget);
    expect(find.text('Start'), findsNothing);
  });

  testWidgets('a done workout day shows as done', (tester) async {
    await open(tester, weekday: 0, done: {0});
    expect(find.text('Done today'), findsOneWidget);
    expect(find.text('Start'), findsNothing);
  });

  testWidgets('a missed workout is offered beside today', (tester) async {
    await open(tester, weekday: 2, done: {});
    expect(find.text('Move day'), findsOneWidget);
    expect(find.text('Missed: Jab day'), findsOneWidget);
  });
}
