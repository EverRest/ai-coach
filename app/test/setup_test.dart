import 'package:ai_coach/db.dart';
import 'package:ai_coach/main.dart';
import 'package:ai_coach/services.dart';
import 'package:ai_coach/silent_output.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:player_engine/player_engine.dart';

import 'today_support.dart';

void main() {
  late AppDb db;
  setUp(() => db = AppDb(NativeDatabase.memory()));
  tearDown(() => db.close());

  Future<void> settle(WidgetTester tester) async {
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
    await tester.pumpAndSettle();
  }

  Future<void> start(WidgetTester tester) async {
    await tester.pumpWidget(
      App(AppServices(db: db, createOutput: SilentOutput.new, programs: [testProgram()], askSetup: true)),
    );
    await settle(tester);
  }

  Future<void> tap(WidgetTester tester, String text) async {
    await tester.scrollUntilVisible(find.text(text), 100);
    await tester.tap(find.text(text));
    await settle(tester);
  }

  testWidgets('a fresh install asks, stores the answers and suggests a program', (tester) async {
    await start(tester);
    expect(find.text('Set up your training'), findsOneWidget);
    await tap(tester, 'Southpaw');
    await tap(tester, 'Heavy bag');
    await tap(tester, 'Show programs');
    expect(find.text('Test program'), findsOneWidget);

    expect(await db.stance(), Stance.southpaw);
    final profile = (await db.profile())!;
    expect(profile.equipment, {Equipment.bag});
    expect(profile.level, Level.beginner);
    expect(await db.setupDone(), isTrue);
  });

  testWidgets('skip leads home and does not ask again', (tester) async {
    await start(tester);
    await tap(tester, 'Skip');
    expect(find.text('Quick timer'), findsOneWidget);
    expect(await db.setupDone(), isTrue);
    expect(await db.profile(), isNull);

    await tester.pumpWidget(App(AppServices(db: db, createOutput: SilentOutput.new, askSetup: true)));
    await settle(tester);
    expect(find.text('Set up your training'), findsNothing);
  });
}
