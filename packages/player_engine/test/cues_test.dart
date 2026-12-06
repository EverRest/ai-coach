import 'package:player_engine/player_engine.dart';
import 'package:test/test.dart';

import 'support.dart';

TimelineItem item(Map<String, dynamic> extra, {int s = 180, String kind = 'work'}) => expand(Workout.fromJson(
      workout([block([seg(kind: kind, s: s, extra: {'cues': 'voice', 'warning_s': 0, ...extra})])]),
    )).items.single;

const combos = ['1', '1-2', '1-2-3', 'slip_lead-2'];
const base = {'cue_every_s': [4, 7], 'drill': {'combos': combos}};

List<CueEvent> cues(TimelineItem i, {int seed = 1, Stance stance = Stance.orthodox}) =>
    buildCues(i, seed, stance);

void main() {
  final spoken = {for (final c in combos) speakCombo(c, Stance.orthodox)};

  test('calls from the set with gaps in the range, none in the last 2 s', () {
    for (var seed = 0; seed < 200; seed++) {
      final calls = cues(item(base), seed: seed);
      var previous = 0;
      for (final c in calls) {
        expect(c.type, CueType.call);
        expect(spoken, contains(c.text));
        expect(c.atMs - previous, inInclusiveRange(4000, 7000));
        previous = c.atMs;
      }
      expect(calls.last.atMs, lessThanOrEqualTo(178000));
      expect(calls.length, inInclusiveRange(25, 45), reason: 'SC-005, seed $seed');
    }
  });

  test('is repeatable for a seed', () {
    String key(int seed) => cues(item(base), seed: seed).map((c) => '${c.atMs}${c.text}').join();
    expect(key(7), key(7));
    expect(key(7), isNot(key(8)));
  });

  test('takes the pool first, then combos, then punches', () {
    Set<String?> texts(Map<String, dynamic> extra) =>
        cues(item({'cue_every_s': [4, 7], ...extra})).map((c) => c.text).toSet();
    expect(texts({'cue_pool': {'directions': ['left'], 'rhythm': ['burst']}, 'drill': {'combos': ['1']}}),
        {'left', 'burst'});
    expect(texts({'drill': {'punches': ['2']}}), {'cross'});
    expect(texts({}), isEmpty);
    expect(texts({'drill': {'combos': ['moonwalk']}}), isEmpty);
  });

  test('says timed cues and drops calls near them and near the warning', () {
    final i = item({
      ...base,
      'warning_s': 10,
      'cue_script': [{'at_s': 30, 'say': 'feints'}, {'at_s': 60, 'say': 'attack'}],
    });
    for (var seed = 0; seed < 100; seed++) {
      final all = cues(i, seed: seed);
      final timed = all.where((c) => c.type == CueType.timed);
      expect(timed.map((c) => (c.atMs, c.text)), [(30000, 'feints'), (60000, 'attack')]);
      for (final call in all.where((c) => c.type == CueType.call)) {
        for (final signal in [0, 30000, 60000, 170000, 180000]) {
          expect((call.atMs - signal).abs(), greaterThanOrEqualTo(1500), reason: 'seed $seed');
        }
      }
    }
  });

  test('speaks only in voice work segments', () {
    expect(cues(item({...base, 'cues': 'beeps', 'cue_every_s': null})), isEmpty);
    expect(cues(item({'cues': 'silent', 'cue_script': [{'at_s': 5, 'say': 'x'}]})), isEmpty);
    expect(cues(item({'cue_script': [{'at_s': 5, 'say': 'x'}]}, kind: 'rest')), isEmpty);
    expect(cues(item(base, s: 3)), isEmpty);
  });

  test('uses the stance', () {
    final i = item({'cue_every_s': [4, 7], 'drill': {'punches': ['3']}});
    expect(cues(i, stance: Stance.southpaw).first.text, 'right hook');
  });

  test('the player delivers calls with the current stance', () {
    final clock = _Clock();
    final w = Workout.fromJson(workout([
      block([seg(s: 60, extra: {'cues': 'voice', 'cue_every_s': [4, 7], 'drill': {'punches': ['3']}})]),
    ]));
    final player = Player(expand(w), clock, seed: 1)..start();
    clock.nowMs = 10000;
    expect(player.tick().where((e) => e.type == CueType.call).first.text, 'left hook');
    player.stance = Stance.southpaw;
    clock.nowMs = 25000;
    expect(player.tick().where((e) => e.type == CueType.call).first.text, 'right hook');
  });
}

class _Clock implements Clock {
  @override
  int nowMs = 0;
}
