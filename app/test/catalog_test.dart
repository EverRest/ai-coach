import 'package:ai_coach/db.dart';
import 'package:ai_coach/l10n/app_localizations.dart';
import 'package:ai_coach/screens/catalog_screen.dart';
import 'package:ai_coach/services.dart';
import 'package:ai_coach/silent_output.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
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

  Future<void> open(WidgetTester tester) async {
    final services = AppServices(db: db, createOutput: SilentOutput.new, programs: [testProgram()]);
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: CatalogScreen(services),
      ),
    );
    await settle(tester);
  }

  testWidgets('a filter hides programs that do not match', (tester) async {
    await open(tester);
    expect(find.text('Test program'), findsOneWidget);
    await tester.tap(find.text('Level: Any'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Advanced').last);
    await tester.pumpAndSettle();
    expect(find.text('Test program'), findsNothing);
    expect(find.text('No programs match these filters'), findsOneWidget);
  });

  testWidgets('a program page lists the days and can be set as current', (tester) async {
    await open(tester);
    await tester.tap(find.text('Test program'));
    await settle(tester);
    await tester.tap(find.text('Week 1'));
    await tester.pumpAndSettle();
    expect(find.text('Jab day · 2:00'), findsOneWidget);
    expect(find.text('Mon'), findsOneWidget);
    await tester.tap(find.text('Set as current'));
    await settle(tester);
    expect((await db.currentEnrollment())!.programId, 't');
  });
}
