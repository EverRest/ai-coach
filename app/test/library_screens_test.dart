import 'package:ai_coach/db.dart';
import 'package:ai_coach/main.dart';
import 'package:ai_coach/services.dart';
import 'package:ai_coach/silent_output.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:movement_library/movement_library.dart';
import 'package:player_engine/player_engine.dart';

Library _lib() => Library([
  LibraryItem(
    token: 'pivot_lead_45',
    category: Category.pivotsShifts,
    name: 'Lead-foot pivot 45°',
    summary: 'Turn on the {lead} foot.',
    steps: ['Lift the {lead} heel.', 'Turn.'],
    mistakes: ['Stepping instead of turning.', 'Dropping the hands.'],
  ),
  LibraryItem(token: '1', category: Category.punches, name: 'Jab', summary: 'Lead punch.', steps: ['Punch.']),
]);

Future<void> _settle(WidgetTester tester) async {
  await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
  await tester.pumpAndSettle();
}

void main() {
  late AppDb db;
  setUp(() => db = AppDb(NativeDatabase.memory()));
  tearDown(() => db.close());

  Future<void> open(WidgetTester tester) async {
    await tester.pumpWidget(App(AppServices(db: db, createOutput: SilentOutput.new, library: _lib())));
    await tester.tap(find.text('Library'));
    await _settle(tester);
  }

  testWidgets('lists only categories that have items, then the items', (tester) async {
    await open(tester);
    expect(find.text('Punches'), findsOneWidget);
    expect(find.text('Pivots and shifts'), findsOneWidget);
    expect(find.text('Defense'), findsNothing);

    await tester.tap(find.text('Pivots and shifts'));
    await _settle(tester);
    expect(find.text('Lead-foot pivot 45°'), findsOneWidget);
    expect(find.text('Turn on the {lead} foot.'), findsNothing, reason: 'placeholders are resolved');
  });

  testWidgets('item shows text only when it has no clip, resolved by stance', (tester) async {
    await open(tester);
    await tester.tap(find.text('Pivots and shifts'));
    await _settle(tester);
    await tester.tap(find.text('Lead-foot pivot 45°'));
    await _settle(tester);
    expect(find.text('Turn on the left foot.'), findsOneWidget);
    expect(find.text('1. Lift the left heel.'), findsOneWidget);
    expect(find.text('Common mistakes'), findsOneWidget);
    expect(find.text('Safety'), findsNothing, reason: 'empty sections are hidden');

    await tester.tap(find.text('Southpaw'));
    await _settle(tester);
    expect(find.text('Turn on the right foot.'), findsOneWidget);
    expect(await db.stance(), Stance.southpaw);
  });

  testWidgets('search finds moves by name and says when none match', (tester) async {
    await open(tester);
    await tester.enterText(find.byType(TextField), 'jab');
    await tester.pumpAndSettle();
    expect(find.text('Jab'), findsOneWidget);
    expect(find.text('Lead-foot pivot 45°'), findsNothing);

    await tester.enterText(find.byType(TextField), 'zzz');
    await tester.pumpAndSettle();
    expect(find.text('No moves found'), findsOneWidget);
  });

  testWidgets('Train this opens a valid 3-round workout', (tester) async {
    await open(tester);
    await tester.tap(find.text('Punches'));
    await _settle(tester);
    await tester.tap(find.text('Jab'));
    await _settle(tester);
    await tester.tap(find.text('Train this'));
    await _settle(tester);
    expect(find.text('Train: Jab'), findsOneWidget);
    expect(find.text('Round 1: slow'), findsOneWidget);
    expect(find.text('Round 2: combinations'), findsOneWidget);
    expect(find.text('Start'), findsOneWidget);
    expect(find.byIcon(Icons.error_outline), findsNothing);
  });
}
