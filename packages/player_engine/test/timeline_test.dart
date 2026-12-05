import 'package:player_engine/player_engine.dart';
import 'package:test/test.dart';

import 'support.dart';

Timeline timeline(List<Map<String, dynamic>> blocks) => expand(Workout.fromJson(workout(blocks)));

void main() {
  test('repeats segments', () {
    final t = timeline([block([seg(), seg(kind: 'rest')], repeat: 18)]);
    expect(t.items, hasLength(36));
    expect(t.totalMs, 360000);
    final last = t.items.last;
    expect((last.index, last.blockIndex, last.blockTitle, last.rep, last.repCount), (35, 0, 'B', 18, 18));
    expect((last.startMs, last.endMs), (350000, 360000));
  });

  test('puts rest between repetitions only', () {
    final t = timeline([block([seg(s: 180)], repeat: 3, rest: 60)]);
    expect(t.items.map((i) => i.segment.kind), [
      SegmentKind.work, SegmentKind.rest, SegmentKind.work, SegmentKind.rest, SegmentKind.work,
    ]);
    expect(t.totalMs, 660000);
    expect(t.items[1].segment.durationS, 60);
  });

  test('finds the position at the boundaries', () {
    final t = timeline([block([seg(), seg(kind: 'rest', s: 5)])]);
    Position at(int ms) => t.positionAt(ms);
    expect((at(0).item.index, at(0).remainingMs, at(0).finished), (0, 10000, false));
    expect((at(9999).item.index, at(9999).remainingMs), (0, 1));
    expect((at(10000).item.index, at(10000).remainingMs), (1, 5000));
    expect((at(14999).item.index, at(14999).remainingMs), (1, 1));
    expect((at(15000).finished, at(15000).remainingMs, at(15000).item.index), (true, 0, 1));
    expect(at(99999).finished, isTrue);
  });
}
