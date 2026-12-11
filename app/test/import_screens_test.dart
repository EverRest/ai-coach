import 'dart:convert';
import 'dart:io';

import 'package:ai_coach/db.dart';
import 'package:ai_coach/import_client.dart';
import 'package:ai_coach/l10n/app_localizations.dart';
import 'package:ai_coach/screens/import_screen.dart';
import 'package:ai_coach/screens/server_screen.dart';
import 'package:ai_coach/services.dart';
import 'package:ai_coach/silent_output.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

Map<String, dynamic> _workout() => {
  'version': 1,
  'id': 'imported',
  'title': 'Heavy bag',
  'level': 'beginner',
  'blocks': [
    {
      'title': 'R1',
      'segments': [
        {'kind': 'work', 'duration_s': 60},
      ],
    },
  ],
};

/// A 1x1 PNG.
final _png = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNk+M9QDwADhgGAWjR9awAAAABJRU5ErkJggg==',
);

void main() {
  late AppDb db;
  late Directory photos;
  setUp(() {
    db = AppDb(NativeDatabase.memory());
    photos = Directory.systemTemp.createTempSync('photos');
  });
  tearDown(() async {
    await db.close();
    photos.deleteSync(recursive: true);
  });

  final bodies = <Map<String, dynamic>>[];
  String? failure;

  AppServices services() => AppServices(
    db: db,
    createOutput: SilentOutput.new,
    pickPhoto: () async => _png,
    photoDir: () async => photos,
    convert: (url, token, body) async {
      bodies.add(body);
      if (failure != null) throw ImportError(failure!);
      return ImportResult([_workout()], const [ImportWarning(0, 'Round duration not given, set 3 min', [])]);
    },
  );

  setUp(() {
    bodies.clear();
    failure = null;
  });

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

  testWidgets('server screen saves the address and the token', (tester) async {
    await show(tester, ServerScreen(services()));
    await tester.enterText(find.widgetWithText(TextField, 'Server address'), ' https://mac.ts.net ');
    await tester.enterText(find.widgetWithText(TextField, 'Token'), 'secret');
    await tester.tap(find.text('Save'));
    await settle(tester);
    expect(await db.server(), (url: 'https://mac.ts.net', token: 'secret'));
  });

  testWidgets('a failed conversion keeps the text for a retry', (tester) async {
    failure = 'network';
    await show(tester, ImportScreen(services()));
    await tester.enterText(find.byType(TextField), '3 rounds on the bag');
    await tester.tap(find.text('Convert'));
    await settle(tester);
    expect(find.text('The server cannot be reached.'), findsOneWidget);
    expect(find.text('3 rounds on the bag'), findsOneWidget);
    failure = null;
    await tester.tap(find.text('Convert'));
    await settle(tester);
    expect(find.text('Round duration not given, set 3 min'), findsOneWidget);
    expect(bodies.last, {'text': '3 rounds on the bag'});
  });

  testWidgets('save a draft: source import with the text', (tester) async {
    await show(tester, ImportScreen(services()));
    await tester.enterText(find.byType(TextField), 'x' * 600);
    await tester.tap(find.text('Convert'));
    await settle(tester);
    await tester.tap(find.text('Save'));
    await settle(tester);
    expect(find.text('Saved'), findsOneWidget);
    final row = (await db.select(db.userWorkouts).get()).single;
    expect(row.source, 'import');
    expect(row.sourceRef, 'x' * 500);
  });

  testWidgets('a photo is sent as an image and kept with the saved draft', (tester) async {
    await show(tester, ImportScreen(services()));
    await tester.tap(find.text('Choose photo'));
    await settle(tester);
    await tester.tap(find.text('Convert'));
    await settle(tester);
    expect(bodies.single, {
      'image': {'media_type': 'image/png', 'data': base64Encode(_png)},
    });
    expect(find.byType(Image), findsOneWidget);
    await tester.tap(find.text('Save'));
    // The file writes are real I/O: each step needs the real event loop once.
    for (var i = 0; i < 5; i++) {
      await settle(tester);
    }
    final row = (await db.select(db.userWorkouts).get()).single;
    expect(row.sourceRef, startsWith('photo:'));
    final file = File('${photos.path}/${row.sourceRef!.substring(6)}');
    expect(file.readAsBytesSync(), _png);
  });
}
