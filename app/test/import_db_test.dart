import 'package:ai_coach/db.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

Map<String, dynamic> _w(String id) => {'id': id, 'title': id};

void main() {
  test('the server settings are stored', () async {
    final db = AppDb(NativeDatabase.memory());
    addTearDown(db.close);
    expect(await db.server(), (url: '', token: ''));
    await db.setServer('https://mac.tail.ts.net', 'secret');
    expect(await db.server(), (url: 'https://mac.tail.ts.net', token: 'secret'));
  });

  test('delete returns the photo only when no other workout uses it', () async {
    final db = AppDb(NativeDatabase.memory());
    addTearDown(db.close);
    await db.saveUserWorkout(_w('a'), source: 'import', sourceRef: 'photo:p.jpg');
    await db.saveUserWorkout(_w('b'), source: 'import', sourceRef: 'photo:p.jpg');
    await db.saveUserWorkout(_w('c'), source: 'import', sourceRef: '3 rounds');
    expect(await db.deleteUserWorkout('a'), isNull);
    expect(await db.deleteUserWorkout('b'), 'p.jpg');
    expect(await db.deleteUserWorkout('c'), isNull);
  });

  test('schema 6 data survives the upgrade', () async {
    final db = AppDb(
      NativeDatabase.memory(
        setup: (raw) {
          raw.execute(
            'CREATE TABLE user_workouts (id TEXT NOT NULL PRIMARY KEY, json TEXT NOT NULL, '
            'source TEXT NOT NULL, copied_from TEXT, updated_at INTEGER NOT NULL)',
          );
          raw.execute("INSERT INTO user_workouts VALUES ('old', '{\"id\":\"old\"}', 'created', NULL, 0)");
          raw.execute('PRAGMA user_version = 6');
        },
      ),
    );
    addTearDown(db.close);
    await db.saveUserWorkout(_w('new'), source: 'import', sourceRef: 'text');
    expect((await db.myWorkouts()).map((w) => w['id']), containsAll(['old', 'new']));
  });
}
