import 'dart:convert';
import 'dart:io';

import 'package:movement_library/movement_library.dart';
import 'package:player_engine/player_engine.dart';
import 'package:test/test.dart';

LibraryItem _item({List<String> related = const [], String token = 'pivot_lead_45'}) => LibraryItem(
      token: token,
      category: Category.pivotsShifts,
      name: 'Lead-foot pivot 45°',
      summary: 's',
      steps: ['x'],
      related: related,
    );

List<Segment> _segments(Workout w, SegmentKind kind) =>
    [for (final b in w.blocks) for (final s in b.segments) if (s.kind == kind) s];

void main() {
  test('3 rounds of 2 min with 30 s rest between them', () {
    final w = trainWorkout(_item());
    expect(_segments(w, SegmentKind.work).map((s) => s.durationS), [120, 120, 120]);
    expect(_segments(w, SegmentKind.rest).map((s) => s.durationS), [30, 30]);
    expect(expand(w).totalMs, 420000);
    expect(w.title, 'Train: Lead-foot pivot 45°');
  });

  test('round 1 and 3 call the move; round 2 calls the related combinations', () {
    final w = trainWorkout(_item(related: ['1-pivot_lead_45', '1-2-pivot_lead_45']));
    final rounds = _segments(w, SegmentKind.work).map((s) => s.drill!.combos).toList();
    expect(rounds, [
      ['pivot_lead_45'],
      ['1-pivot_lead_45', '1-2-pivot_lead_45'],
      ['pivot_lead_45'],
    ]);
  });

  test('with no related combinations round 2 calls the move alone', () {
    final rounds = _segments(trainWorkout(_item()), SegmentKind.work).map((s) => s.drill!.combos).toList();
    expect(rounds[1], ['pivot_lead_45']);
  });

  test('round 1 is slow: fewer calls than round 3 is free', () {
    final work = _segments(trainWorkout(_item()), SegmentKind.work);
    expect(work[0].note, isNotNull);
    expect(work[0].cueEveryS!.$1, greaterThan(work[1].cueEveryS!.$1));
  });

  test('titles can be replaced for another language', () {
    final w = trainWorkout(_item(), title: 'Тренуй', roundTitles: ['A', 'B', 'C']);
    expect(w.title, 'Тренуй: Lead-foot pivot 45°');
    expect(w.blocks.map((b) => b.title), ['A', 'B', 'C']);
  });

  test('every real library item gives a valid workout', () {
    final json = jsonDecode(File('../../app/assets/library/library.json').readAsStringSync()) as Map<String, dynamic>;
    final lib = Library.fromJson(json);
    expect(lib.items, isNotEmpty);
    for (final item in lib.items) {
      final result = validate(trainWorkout(item).toJson());
      expect(result.errors, isEmpty, reason: item.token);
      expect(result.warnings, isEmpty, reason: item.token);
    }
  });
}
