import 'package:ai_coach/db.dart';
import 'package:ai_coach/l10n/app_localizations.dart';
import 'package:ai_coach/screens/editor_screen.dart';
import 'package:ai_coach/screens/workouts_screen.dart';
import 'package:ai_coach/services.dart';
import 'package:ai_coach/silent_output.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:player_engine/player_engine.dart';

Map<String, dynamic> _preset() => {
  'version': 1,
  'id': 'preset',
  'title': 'Preset',
  'level': 'beginner',
  'blocks': [
    {
      'title': 'Intervals',
      'repeat': 18,
      'segments': [
        {'kind': 'work', 'duration_s': 10},
      ],
    },
  ],
};

void main() {
  late AppDb db;
  late AppServices services;
  setUp(() {
    db = AppDb(NativeDatabase.memory());
    services = AppServices(db: db, createOutput: SilentOutput.new);
  });
  tearDown(() => db.close());

  Future<void> settle(WidgetTester tester) async {
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
    await tester.pumpAndSettle();
  }

  Future<void> show(WidgetTester tester, Widget screen) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: screen,
      ),
    );
    await settle(tester);
  }

  Finder field(String label) => find.widgetWithText(TextFormField, label);

  testWidgets('copy a preset, change repeat, save: the preset stays unchanged', (tester) async {
    final preset = _preset();
    await show(tester, WorkoutDetailScreen(services, Loaded(preset)));
    await tester.tap(find.byTooltip('Copy and edit'));
    await settle(tester);
    await tester.enterText(field('Repeat'), '12');
    await tester.pump();
    expect(find.text('Total time 2:00'), findsOneWidget);
    await tester.tap(find.text('Save'));
    await settle(tester);

    final saved = (await db.myWorkouts()).single;
    final workout = Workout.fromJson(saved);
    expect(workout.blocks.single.repeat, 12);
    expect(workout.id, isNot('preset'));
    expect((preset['blocks'] as List).single['repeat'], 18);
  });

  testWidgets('an invalid value blocks the save and shows at the field', (tester) async {
    await show(tester, EditorScreen(services, _preset()));
    await tester.enterText(field('Repeat'), '0');
    await tester.pump();
    expect(find.text('must be an integer from 1 to 100'), findsOneWidget);
    expect(tester.widget<FilledButton>(find.widgetWithText(FilledButton, 'Save')).onPressed, isNull);
    expect(await db.myWorkouts(), isEmpty);
  });

  testWidgets('a segment can be edited with a combination from the picker', (tester) async {
    await show(tester, EditorScreen(services, _preset()));
    await tester.tap(find.text('work · 0:10'));
    await settle(tester);
    await tester.enterText(field('Duration, s'), '30');
    await tester.scrollUntilVisible(find.text('Exercise'), 200, scrollable: find.byType(Scrollable).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add combination').first);
    await settle(tester);
    await tester.tap(find.widgetWithText(ActionChip, 'Jab'));
    await tester.tap(find.widgetWithText(ActionChip, 'Cross'));
    await tester.pump();
    expect(find.text('jab, cross'), findsOneWidget);
    await tester.tap(find.text('Done'));
    await settle(tester);
    await tester.pageBack();
    await settle(tester);
    await tester.tap(find.text('Save'));
    await settle(tester);

    final segment = Workout.fromJson((await db.myWorkouts()).single).blocks.single.segments.single;
    expect(segment.durationS, 30);
    expect(segment.drill!.combos, ['1-2']);
  });
}
