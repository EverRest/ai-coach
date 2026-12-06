import 'dart:convert';
import 'dart:io';

import 'package:player_engine/player_engine.dart';
import 'package:test/test.dart';

void main() {
  final dir = Directory('../../app/assets/workouts');
  final files = dir.existsSync() ? dir.listSync().whereType<File>().where((f) => f.path.endsWith('.json')).toList() : <File>[];

  test('the three sample workouts exist', () {
    expect(files.map((f) => f.uri.pathSegments.last).toSet(),
        {'bag_intervals.json', 'angles_rhythm.json', 'daily_technique_15.json'});
  });

  for (final file in files) {
    test('${file.uri.pathSegments.last} is valid', () {
      final json = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
      final r = validate(json);
      expect(r.errors, isEmpty);
      expect(r.warnings, isEmpty, reason: 'every token is in the vocabulary');
      expect(expand(Workout.fromJson(json)).totalMs, greaterThan(0));
    });
  }

  test('bag intervals follow the 6-round plan', () {
    final w = Workout.fromJson(jsonDecode(File('${dir.path}/bag_intervals.json').readAsStringSync()) as Map<String, dynamic>);
    final intervals = w.blocks.where((b) => b.repeat == 18).toList();
    expect(intervals, hasLength(3));
    expect(intervals.map((b) => b.segments.first.drill!.punches),
        [['1', '2', '3', '4', '5', '6'], ['3', '4', '5', '6'], ['1', '2']]);
    expect(w.blocks.last.segments.single.equipment, Equipment.rope);
    expect(w.blocks.last.segments.single.durationS, 600);
  });

  test('daily technique takes 15 minutes', () {
    final w = Workout.fromJson(jsonDecode(File('${dir.path}/daily_technique_15.json').readAsStringSync()) as Map<String, dynamic>);
    expect(expand(w).totalMs, 15 * 60 * 1000);
  });
}
