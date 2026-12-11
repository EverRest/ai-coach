import 'package:player_engine/player_engine.dart';
import 'package:test/test.dart';

void main() {
  test('maps the values to a prep block and a rounds block', () {
    final w = quickTimerWorkout((rounds: 3, workS: 180, restS: 60, prepS: 10, warningS: 10));
    expect(w.blocks.map((b) => b.title), ['Get ready', 'Rounds']);
    expect(w.blocks[0].segments.single.kind, SegmentKind.prep);
    expect((w.blocks[1].repeat, w.blocks[1].restBetweenS), (3, 60));
    final work = w.blocks[1].segments.single;
    expect((work.kind, work.durationS, work.warningS, work.cues), (SegmentKind.work, 180, 10, CueMode.beeps));
    expect(expand(w).totalMs, 670000);
  });

  test('omits zero prep, zero rest and a warning that does not fit', () {
    final w = quickTimerWorkout((rounds: 2, workS: 10, restS: 0, prepS: 0, warningS: 10));
    expect(w.blocks.single.title, 'Rounds');
    expect(w.blocks.single.restBetweenS, isNull);
    expect(w.blocks.single.segments.single.warningS, 0);
    expect(validate(w.toJson()).errors, isEmpty);
  });

  test('every preset is a valid workout', () {
    expect(quickTimerPresets.keys, ['3x3', '12x3', '10-10x18', 'tabata']);
    for (final preset in quickTimerPresets.values) {
      expect(validate(quickTimerWorkout(preset).toJson()).errors, isEmpty);
    }
    final tabata = quickTimerPresets['tabata']!;
    expect((tabata.rounds, tabata.workS, tabata.restS), (8, 20, 10));
  });

  test('block titles can be given in the app language', () {
    final w = quickTimerWorkout((rounds: 1, workS: 60, restS: 0, prepS: 5, warningS: 0),
        prepTitle: 'Приготуватись', roundsTitle: 'Раунди');
    expect(w.blocks.map((b) => b.title), ['Приготуватись', 'Раунди']);
  });
}
