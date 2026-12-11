import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:ai_coach/db.dart';
import 'package:ai_coach/main.dart';
import 'package:ai_coach/screens/home_screen.dart';
import 'package:ai_coach/services.dart';
import 'package:ai_coach/session.dart';
import 'package:ai_coach/silent_output.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:player_engine/player_engine.dart';

class FakeClock implements Clock {
  @override
  int nowMs = 0;
}

/// Holds the lock for one second, as the user does.
Future<void> unlock(WidgetTester tester) async {
  final g = await tester.startGesture(tester.getCenter(find.byTooltip('Hold to unlock')));
  await tester.pump(const Duration(milliseconds: 1100));
  await g.up();
  await tester.pump();
}

void main() {
  testWidgets('quick timer: open, start, count down, stop', (tester) async {
    final clock = FakeClock();
    final db = AppDb(NativeDatabase.memory());
    addTearDown(db.close);
    await tester.pumpWidget(App(AppServices(db: db, createOutput: SilentOutput.new, createClock: () => clock)));

    await tester.tap(find.text('Quick timer'));
    await tester.pumpAndSettle();
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
    await tester.pumpAndSettle();
    expect(find.text('3:00'), findsOneWidget, reason: 'work time of the default 3 x 3 min');

    await tester.tap(find.text('Start'));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    expect(find.text('GET READY'), findsOneWidget);
    expect(find.text('0:10'), findsOneWidget);

    clock.nowMs = 3000;
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('0:07'), findsOneWidget);

    clock.nowMs = 10000;
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('WORK'), findsOneWidget);
    expect(find.text('3:00'), findsOneWidget);

    await unlock(tester);
    await tester.tap(find.byTooltip('Stop'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Stop'));
    await tester.pumpAndSettle();
    expect(find.text('WORK'), findsNothing);
    expect(find.widgetWithText(FilledButton, 'Start'), findsOneWidget, reason: 'back on the quick timer screen');
  });

  testWidgets('controls are locked until the lock is held for one second', (tester) async {
    final clock = FakeClock();
    final db = AppDb(NativeDatabase.memory());
    addTearDown(db.close);
    final awake = <bool>[];
    await tester.pumpWidget(
      App(AppServices(db: db, createOutput: SilentOutput.new, createClock: () => clock, keepAwake: awake.add)),
    );
    Future<void> settle() async {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
      await tester.pumpAndSettle(const Duration(milliseconds: 100));
    }

    await tester.tap(find.text('Quick timer'));
    await settle();
    await tester.tap(find.text('Start'));
    await settle();
    expect(awake, [true], reason: 'the screen stays on during the workout');

    expect(find.byTooltip('Pause'), findsNothing, reason: 'locked at the start');
    final lock = find.byTooltip('Hold to unlock');
    var g = await tester.startGesture(tester.getCenter(lock));
    await tester.pump(const Duration(milliseconds: 600));
    await g.up();
    await tester.pump();
    expect(find.byTooltip('Pause'), findsNothing, reason: 'a short press does not unlock');

    g = await tester.startGesture(tester.getCenter(lock));
    await tester.pump(const Duration(milliseconds: 1100));
    await g.up();
    await tester.pump();
    expect(find.byTooltip('Pause'), findsOneWidget);

    await tester.pump(const Duration(seconds: 5, milliseconds: 100));
    expect(find.byTooltip('Pause'), findsNothing, reason: 'locked again after 5 s');

    g = await tester.startGesture(tester.getCenter(lock));
    await tester.pump(const Duration(milliseconds: 1100));
    await g.up();
    await tester.pump();
    await tester.tap(find.byTooltip('Pause'));
    await tester.pump(const Duration(seconds: 10));
    expect(find.byTooltip('Resume'), findsOneWidget, reason: 'a paused workout stays unlocked');

    await tester.tap(find.byTooltip('Stop'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Stop'));
    await settle();
    expect(awake, [true, false]);
  });

  testWidgets('workouts: the three samples are listed and valid', (tester) async {
    final db = AppDb(NativeDatabase.memory());
    addTearDown(db.close);
    await tester.pumpWidget(App(AppServices(db: db, createOutput: SilentOutput.new)));
    await tester.tap(find.text('Workouts'));
    await tester.pumpAndSettle();
    for (final title in ['Bag intervals', 'Angles and rhythm', 'Daily technique 15 min']) {
      expect(find.text(title), findsOneWidget);
    }
    expect(find.byIcon(Icons.error_outline), findsNothing);
    await tester.tap(find.text('Bag intervals'));
    await tester.pumpAndSettle();
    expect(find.text('Round 3 · Bag, all punches, 10 s / 10 s'), findsOneWidget);
    expect(find.text('18 × 0:20'), findsAtLeastNWidgets(1), reason: 'the list builds only what is in view');
  });

  testWidgets('a run longer than a minute is saved, summarized and listed', (tester) async {
    final clock = FakeClock();
    final db = AppDb(NativeDatabase.memory());
    addTearDown(db.close);
    await tester.pumpWidget(App(AppServices(db: db, createOutput: SilentOutput.new, createClock: () => clock)));

    Future<void> settle() async {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
      await tester.pumpAndSettle(const Duration(milliseconds: 100));
    }

    await tester.tap(find.text('Quick timer'));
    await settle();
    await tester.tap(find.text('Start'));
    await settle();
    clock.nowMs = 75000;
    await tester.pump(const Duration(milliseconds: 100));
    await unlock(tester);
    await tester.tap(find.byTooltip('Stop'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Stop'));
    await settle();

    expect(find.text('Summary'), findsOneWidget);
    expect(find.text('1:15'), findsOneWidget, reason: 'trained time');
    await tester.tap(find.text('Save'));
    await settle();
    expect((await tester.runAsync(db.allSessions))!, hasLength(1));

    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    await tester.tap(find.text('History'));
    await settle();
    expect(find.byType(ListTile), findsOneWidget);
  });

  group('after the app was closed during a workout', () {
    final workout = Workout.fromJson({
      'version': 1,
      'id': 'w',
      'title': 'Saved workout',
      'level': 'beginner',
      'blocks': [
        {
          'title': 'Rounds',
          'repeat': 2,
          'rest_between_s': 10,
          'segments': [
            {'kind': 'work', 'duration_s': 30},
          ],
        },
      ],
    });
    late AppDb db;
    late FakeClock clock;

    Future<void> openApp(WidgetTester tester) async {
      clock = FakeClock();
      db = AppDb(NativeDatabase.memory());
      addTearDown(db.close);
      await tester.runAsync(
        () => db.saveRun(
          RunState(
            workout: workout,
            itemIndex: 2,
            activeMs: 40000,
            completed: [0, 1],
            skipped: [],
            startedAt: DateTime.now(),
          ),
        ),
      );
      await tester.pumpWidget(App(AppServices(db: db, createOutput: SilentOutput.new, createClock: () => clock)));
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
      await tester.pumpAndSettle(const Duration(milliseconds: 100));
    }

    testWidgets('the app offers to resume at the start of the segment', (tester) async {
      await openApp(tester);
      expect(find.text('Resume the workout?'), findsOneWidget);
      expect(find.textContaining('Saved workout'), findsOneWidget);

      await tester.tap(find.text('Resume'));
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
      await tester.pumpAndSettle(const Duration(milliseconds: 100));
      expect(find.text('WORK'), findsOneWidget);
      expect(find.text('0:30'), findsOneWidget);
      expect(find.text('2 / 2'), findsNothing, reason: 'the title shows the repetition');

      await unlock(tester);
      await tester.tap(find.byTooltip('Stop'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(FilledButton, 'Stop'));
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
      await tester.pumpAndSettle(const Duration(milliseconds: 100));
      expect(await tester.runAsync(db.loadRun), isNull, reason: 'a stopped run is not offered again');
    });

    testWidgets('discarding deletes the saved run', (tester) async {
      await openApp(tester);
      await tester.tap(find.text('Discard'));
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
      await tester.pumpAndSettle();
      expect(await tester.runAsync(db.loadRun), isNull);
      expect(find.text('Resume the workout?'), findsNothing);
    });
  });

  testWidgets('settings: stance, voice and screen on are stored', (tester) async {
    final db = AppDb(NativeDatabase.memory());
    addTearDown(db.close);
    await tester.pumpWidget(App(AppServices(db: db, createOutput: SilentOutput.new)));
    Future<void> settle() async {
      await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
      await tester.pumpAndSettle(const Duration(milliseconds: 100));
    }

    await tester.tap(find.byTooltip('Settings'));
    await settle();
    await tester.tap(find.text('Southpaw'));
    await settle();
    await tester.tap(find.widgetWithText(SwitchListTile, 'Voice cues'));
    await settle();
    await tester.tap(find.widgetWithText(SwitchListTile, 'Keep the screen on'));
    await settle();

    expect(await tester.runAsync(db.stance), Stance.southpaw);
    expect(await tester.runAsync(db.voiceEnabled), isFalse);
    expect(await tester.runAsync(db.keepScreenOn), isFalse);
  });

  testWidgets('the player fits a small phone at 1.5x text', (tester) async {
    tester.view.physicalSize = const Size(360 * 3, 640 * 3);
    tester.view.devicePixelRatio = 3;
    tester.platformDispatcher.textScaleFactorTestValue = 1.5;
    addTearDown(() {
      tester.view.reset();
      tester.platformDispatcher.clearAllTestValues();
    });
    final clock = FakeClock();
    final db = AppDb(NativeDatabase.memory());
    addTearDown(db.close);
    final services = AppServices(db: db, createOutput: SilentOutput.new, createClock: () => clock);
    final json = jsonDecode(File('assets/workouts/angles_rhythm.json').readAsStringSync()) as Map<String, dynamic>;
    final workout = Workout.fromJson(json);
    final bag = expand(workout).items.firstWhere((i) => i.segment.equipment == Equipment.bag && i.rep == 1);

    await tester.pumpWidget(App(services));
    unawaited(services.run(tester.element(find.byType(HomeScreen)), workout));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 300)));
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
    expect(find.text('GET READY'), findsOneWidget);

    clock.nowMs = bag.startMs + 1000;
    await tester.pump(const Duration(milliseconds: 100));
    expect(find.text('WORK'), findsOneWidget);
    expect(find.text('Heavy bag'), findsOneWidget);
    expect(tester.takeException(), isNull, reason: 'no overflow');

    await tester.tap(find.byTooltip('Overview'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    await tester.tapAt(const Offset(10, 10));
    await tester.pumpAndSettle();
    await unlock(tester);
    await tester.tap(find.byTooltip('Stop'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Stop'));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 300)));
    await tester.pumpAndSettle(const Duration(milliseconds: 100));
  });
}
