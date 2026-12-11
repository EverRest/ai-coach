import 'dart:io';

import 'package:player_engine/player_engine.dart';
import 'package:test/test.dart';

void main() {
  test('the vocabulary has every seed token', () {
    final seed = File('../../docs/seed/tokens.yaml').readAsStringSync();
    final ids = RegExp(r'\{ id: "?([a-z0-9_]+)').allMatches(seed).map((m) => m.group(1)!);
    expect(ids.length, greaterThan(60));
    expect(ids.where((id) => findToken(id) == null), isEmpty);
  });

  test('resolveSides replaces placeholders by stance', () {
    expect(resolveSides('Turn the {lead} foot, keep the {rear} hand up.', Stance.orthodox),
        'Turn the left foot, keep the right hand up.');
    expect(resolveSides('Turn the {lead} foot, keep the {rear} hand up.', Stance.southpaw),
        'Turn the right foot, keep the left hand up.');
    expect(resolveSides('No sides here.', Stance.southpaw), 'No sides here.');
  });

  test('resolves lead and rear from the stance', () {
    expect(speakToken('3', Stance.orthodox), 'left hook');
    expect(speakToken('3', Stance.southpaw), 'right hook');
    expect(speakToken('slip_rear', Stance.orthodox), 'slip right');
    expect(speakToken('slip_rear', Stance.southpaw), 'slip left');
    expect(speakToken('3b', Stance.orthodox), 'left hook to the body');
  });

  test('joins a combination and leaves out unknown tokens', () {
    expect(speakCombo('1-2-pivot_lead_45', Stance.orthodox), 'jab, cross, pivot');
    expect(speakCombo('1-moonwalk-2', Stance.orthodox), 'jab, cross');
    expect(speakCombo('moonwalk', Stance.orthodox), isNull);
    expect(speakToken('moonwalk', Stance.orthodox), isNull);
    expect(tokenLabel('moonwalk'), 'moonwalk');
    expect(tokenLabel('2b'), 'Cross to the body');
  });
}
