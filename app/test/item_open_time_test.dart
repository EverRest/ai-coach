/// A regression guard for SC-003 (item opens in under 300 ms). A debug test on a busy machine has
/// random slow opens, so it checks the median. Measure the real limit on a device in profile mode.
library;

import 'dart:convert';
import 'dart:io';

import 'package:ai_coach/db.dart';
import 'package:ai_coach/l10n/app_localizations.dart';
import 'package:ai_coach/screens/item_screen.dart';
import 'package:ai_coach/services.dart';
import 'package:ai_coach/silent_output.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:movement_library/movement_library.dart';

void main() {
  testWidgets('every bundled item opens quickly', (tester) async {
    final db = AppDb(NativeDatabase.memory());
    addTearDown(db.close);
    final library = Library.fromJson(
      jsonDecode(File('assets/library/library.json').readAsStringSync()) as Map<String, dynamic>,
    );
    final services = AppServices(db: db, createOutput: SilentOutput.new, library: library);
    final items = [for (final c in Category.values) ...library.byCategory(c)];
    expect(items, isNotEmpty);

    Future<Duration> open(LibraryItem item) async {
      await tester.pumpWidget(const SizedBox.shrink());
      final watch = Stopwatch()..start();
      await tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: ItemScreen(services, item, key: ValueKey(item.token)),
        ),
      );
      // The text appears after the stance is read from the database.
      while (find.byType(ListView).evaluate().isEmpty && watch.elapsed < const Duration(seconds: 2)) {
        await tester.runAsync(() => Future<void>.delayed(const Duration(milliseconds: 1)));
        await tester.pump();
      }
      watch.stop();
      expect(find.byType(ListView), findsOneWidget, reason: item.token);
      return watch.elapsed;
    }

    // The first open in a debug test also compiles Flutter code (JIT). A release build does not.
    await open(items.first);

    final times = <Duration>[for (final item in items) await open(item)]..sort();
    final median = times[times.length ~/ 2];
    debugPrint(
      'SC-003: ${items.length} items, median ${median.inMilliseconds} ms, worst ${times.last.inMilliseconds} ms',
    );
    expect(median, lessThan(const Duration(milliseconds: 300)));
  });
}
