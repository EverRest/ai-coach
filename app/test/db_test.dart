import 'package:ai_coach/db.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:player_engine/player_engine.dart';

void main() {
  late AppDb db;
  setUp(() => db = AppDb(NativeDatabase.memory()));
  tearDown(() => db.close());

  test('returns the defaults', () async {
    expect(await db.stance(), Stance.orthodox);
    expect(await db.voiceEnabled(), isTrue);
    expect(await db.keepScreenOn(), isTrue);
    expect(await db.quickTimer(), (rounds: 3, workS: 180, restS: 60, prepS: 10, warningS: 10));
  });

  test('stores each setting', () async {
    await db.setStance(Stance.southpaw);
    await db.setVoiceEnabled(false);
    await db.setKeepScreenOn(false);
    const timer = (rounds: 12, workS: 120, restS: 30, prepS: 0, warningS: 5);
    await db.setQuickTimer(timer);
    await db.setQuickTimer(timer); // a second write replaces the first

    expect(await db.stance(), Stance.southpaw);
    expect(await db.voiceEnabled(), isFalse);
    expect(await db.keepScreenOn(), isFalse);
    expect(await db.quickTimer(), timer);
  });
}
