import 'package:ai_coach/db.dart';
import 'package:ai_coach/main.dart';
import 'package:ai_coach/services.dart';
import 'package:ai_coach/silent_output.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:movement_library/movement_library.dart';

Future<void> _settle(WidgetTester tester) async {
  await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 200)));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('status set on an item shows in the list and the counts, and clears', (tester) async {
    final db = AppDb(NativeDatabase.memory());
    addTearDown(db.close);
    final library = Library([
      LibraryItem(token: '1', category: Category.punches, name: 'Jab', summary: 'Lead punch.', steps: ['Punch.']),
    ]);
    await tester.pumpWidget(App(AppServices(db: db, createOutput: SilentOutput.new, library: library)));
    Future<void> tap(Finder f) async {
      await tester.tap(f);
      await _settle(tester);
    }

    await tap(find.text('Library'));
    await tap(find.text('Punches'));
    await tap(find.text('Jab'));
    await tap(find.text('Stable'));
    await tap(find.byType(BackButton));
    expect(find.byIcon(Icons.adjust), findsOneWidget);
    expect(find.text('0 / 1 mastered'), findsOneWidget);

    await tap(find.text('Jab'));
    expect(tester.widget<ChoiceChip>(find.widgetWithText(ChoiceChip, 'Stable')).selected, isTrue, reason: 'is kept');
    await tap(find.text('Mastered'));
    await tap(find.byType(BackButton));
    expect(find.byIcon(Icons.check_circle), findsOneWidget);
    expect(find.text('1 / 1 mastered'), findsOneWidget);
    await tap(find.byType(BackButton));
    expect(find.text('1 / 1 mastered'), findsOneWidget, reason: 'library screen count');

    await tap(find.text('Punches'));
    await tap(find.text('Jab'));
    await tap(find.text('Not set'));
    expect(await db.allMastery(), isEmpty);
    await tap(find.byType(BackButton));
    expect(find.byIcon(Icons.check_circle), findsNothing);
    expect(find.text('0 / 1 mastered'), findsOneWidget);
  });
}
