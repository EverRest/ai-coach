import 'package:player_engine/player_engine.dart';
import 'package:test/test.dart';

import 'support.dart';

void main() {
  test('applies defaults', () {
    final w = Workout.fromJson(workout([block([seg()])]));
    expect(w.blocks.single.repeat, 1);
    expect(w.blocks.single.restBetweenS, isNull);
    final s = w.blocks.single.segments.single;
    expect(s.cues, CueMode.beeps);
    expect(s.partner, isFalse);
    expect(s.warningS, 10);
  });

  test('round-trips every field', () {
    final json = workout([
      block(repeat: 2, rest: 30, [
        seg(s: 180, extra: {
          'equipment': 'bag',
          'drill': {'combos': ['1-2-pivot_lead_45']},
          'cues': 'voice',
          'cue_every_s': [4, 7],
          'cue_script': [{'at_s': 30, 'say': 'feints'}],
          'cue_pool': {'combos': ['1-2'], 'directions': ['left'], 'rhythm': ['burst']},
          'partner': true,
          'intensity': [0.6, 0.7],
          'note': 'n',
          'warning_s': 5,
        }),
      ]),
    ])
      ..addAll({
        'style_tags': ['angles'],
        'equipment': ['bag'],
        'tips': ['t'],
        'self_rating_criteria': ['Balance'],
      });
    final again = Workout.fromJson(Workout.fromJson(json).toJson());
    expect(again.toJson(), Workout.fromJson(json).toJson());
    expect(again.blocks.single.segments.single.drill!.combos, ['1-2-pivot_lead_45']);
    expect(again.blocks.single.segments.single.cueEveryS, (4, 7));
    expect(again.selfRatingCriteria, ['Balance']);
  });

  test('a saved short segment stays valid', () {
    final saved = Workout.fromJson(workout([block([seg(s: 10)])])).toJson();
    expect(validate(saved).errors, isEmpty);
  });

  test('rejects unknown fields', () {
    expect(() => Workout.fromJson(workout([block([seg(extra: {'x': 1})])])), throwsFormatException);
    expect(() => Workout.fromJson(workout([block([seg()])])..['x'] = 1), throwsFormatException);
  });
}
