import 'package:player_engine/player_engine.dart';
import 'package:test/test.dart';

import 'support.dart';

List<String> errorPaths(Map<String, dynamic> json) => validate(json).errors.map((e) => e.path).toList();

Map<String, dynamic> one(Map<String, dynamic> segment) => workout([block([segment])]);

void main() {
  test('accepts a minimal workout', () {
    final r = validate(one(seg()));
    expect(r.errors, isEmpty);
    expect(r.warnings, isEmpty);
  });

  test('checks the workout fields', () {
    expect(errorPaths(one(seg())..['version'] = 2), ['version']);
    expect(errorPaths(one(seg())..['title'] = ''), ['title']);
    expect(errorPaths(one(seg())..['title'] = 'x' * 121), ['title']);
    expect(errorPaths(one(seg())..['level'] = 'pro'), ['level']);
    expect(errorPaths(one(seg())..remove('id')), ['id']);
    expect(errorPaths(one(seg())..['blocks'] = <dynamic>[]), ['blocks']);
    expect(errorPaths(one(seg())..['x'] = 1), ['x']);
    expect(errorPaths(one(seg())..['self_rating_criteria'] = List.filled(9, 'a')), ['self_rating_criteria']);
  });

  test('checks block limits', () {
    expect(errorPaths(workout([block([seg()], repeat: 0)])), ['blocks[0].repeat']);
    expect(errorPaths(workout([block([seg()], repeat: 101)])), ['blocks[0].repeat']);
    expect(errorPaths(workout([block([seg()], rest: 601)])), ['blocks[0].rest_between_s']);
    expect(errorPaths(workout([block([])])), ['blocks[0].segments']);
  });

  test('checks segment limits and names the path', () {
    expect(errorPaths(one(seg(s: 0))), ['blocks[0].segments[0].duration_s']);
    expect(errorPaths(one(seg(s: 7201))), ['blocks[0].segments[0].duration_s']);
    const p = 'blocks[0].segments[0]';
    expect(errorPaths(one(seg(extra: {'cues': 'voice', 'cue_every_s': [1, 3]}))), ['$p.cue_every_s']);
    expect(errorPaths(one(seg(extra: {'cues': 'voice', 'cue_every_s': [5, 4]}))), ['$p.cue_every_s']);
    expect(errorPaths(one(seg(extra: {'cue_every_s': [4, 7]}))), ['$p.cue_every_s']);
    expect(errorPaths(one(seg(s: 60, extra: {'cue_script': [{'at_s': 60, 'say': 'a'}]}))), ['$p.cue_script[0].at_s']);
    expect(
        errorPaths(one(seg(s: 60, extra: {
          'cue_script': [{'at_s': 30, 'say': 'a'}, {'at_s': 20, 'say': 'b'}]
        }))),
        ['$p.cue_script[1].at_s']);
    expect(errorPaths(one(seg(extra: {'intensity': [0.8, 0.5]}))), ['$p.intensity']);
    expect(errorPaths(one(seg(extra: {'intensity': [0, 2]}))), ['$p.intensity']);
    expect(errorPaths(one(seg(s: 10, extra: {'warning_s': 10}))), ['$p.warning_s']);
    expect(errorPaths(one(seg(kind: 'rest', extra: {'equipment': 'bag'}))), ['$p.equipment']);
    expect(errorPaths(one(seg(kind: 'rest', extra: {'drill': {'punches': ['1']}}))), ['$p.drill']);
    expect(errorPaths(one(seg(extra: {'drill': {'punches': ['1'], 'combos': ['1-2']}}))), ['$p.drill']);
  });

  test('wrong types are errors, not exceptions', () {
    expect(errorPaths(one(seg(extra: {'duration_s': 'ten'}))), ['blocks[0].segments[0].duration_s']);
    expect(errorPaths(one(seg())..['blocks'] = 'x'), ['blocks']);
  });

  test('unknown tokens are warnings', () {
    final r = validate(one(seg(extra: {
      'drill': {'combos': ['1-2-moonwalk', '3b-slip_lead']},
      'cue_pool': {'directions': ['up']},
    })));
    expect(r.errors, isEmpty);
    expect(r.warnings.map((w) => w.message).join(), allOf(contains('moonwalk'), contains('up')));
    expect(r.warnings, hasLength(2));
  });
}
