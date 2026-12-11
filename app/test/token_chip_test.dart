import 'package:ai_coach/db.dart';
import 'package:ai_coach/l10n/app_localizations.dart';
import 'package:ai_coach/services.dart';
import 'package:ai_coach/silent_output.dart';
import 'package:ai_coach/token_chip.dart';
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
    summary: 'Turn.',
    steps: ['Turn on the ball of the foot.'],
  ),
  LibraryItem(token: '3', category: Category.punches, name: 'Lead hook', summary: 'Hook.', steps: ['Hook.']),
]);

void main() {
  late AppDb db;
  late AppServices services;
  setUp(() {
    db = AppDb(NativeDatabase.memory());
    services = AppServices(db: db, createOutput: SilentOutput.new, library: _lib());
  });
  tearDown(() => db.close());

  Future<void> show(WidgetTester tester, Drill drill, {bool linked = true}) => tester.pumpWidget(
    MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: Scaffold(body: DrillChips(services, drill, linked: linked)),
    ),
  );

  test('a body punch uses the item of its base token', () {
    expect(itemFor(_lib(), '3b')?.token, '3');
    expect(itemFor(_lib(), 'moonwalk'), isNull);
  });

  testWidgets('a chip with an item opens it', (tester) async {
    await show(tester, Drill(combos: ['pivot_lead_45-2']));
    await tester.tap(find.text('Lead-foot pivot 45°'));
    await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
    await tester.pumpAndSettle();
    expect(find.text('1. Turn on the ball of the foot.'), findsOneWidget);
  });

  testWidgets('a token with no item is not a link', (tester) async {
    await show(tester, Drill(punches: ['2']));
    final chip = tester.widget<ActionChip>(find.byType(ActionChip));
    expect(chip.onPressed, isNull);
  });

  testWidgets('unlinked chips do not open anything (running player)', (tester) async {
    await show(tester, Drill(punches: ['3']), linked: false);
    expect(tester.widget<ActionChip>(find.byType(ActionChip)).onPressed, isNull);
  });
}
