import 'package:player_engine/player_engine.dart';
import 'package:test/test.dart';

Workout _w(String id, int seconds) => Workout(
      id: id,
      title: id,
      level: Level.beginner,
      equipment: [Equipment.bag],
      blocks: [
        Block(title: 'B', segments: [Segment(kind: SegmentKind.work, durationS: seconds, equipment: Equipment.bag)]),
      ],
    );

Program _p(String id, {Level level = Level.beginner, String goal = 'range', int seconds = 600, bool bag = false}) =>
    Program(
      id: id,
      title: id,
      author: 'editorial',
      description: 'd',
      level: level,
      goal: goal,
      styleTags: [id],
      equipment: [Equipment.shadow, if (bag) Equipment.bag],
      workouts: {'w': _w('w', seconds)},
      weeks: [
        const Week(focus: 'f', days: ['w', null, 'w', null, null, null, null]),
      ],
    );

void main() {
  final programs = [_p('a'), _p('b', level: Level.advanced, goal: 'power', seconds: 3000, bag: true)];
  List<String> ids(CatalogFilter f) => [for (final p in filterPrograms(programs, f)) p.id];

  test('no filter keeps every program', () => expect(ids(const CatalogFilter()), ['a', 'b']));

  test('filters by each value and combines them', () {
    expect(ids(const CatalogFilter(level: Level.advanced)), ['b']);
    expect(ids(const CatalogFilter(goal: 'range')), ['a']);
    expect(ids(const CatalogFilter(style: 'b')), ['b']);
    expect(ids(const CatalogFilter(equipment: Equipment.bag)), ['b']);
    expect(ids(const CatalogFilter(maxMinutes: 20)), ['a']);
    expect(ids(const CatalogFilter(sessionsPerWeek: 2)), ['a', 'b']);
    expect(ids(const CatalogFilter(sessionsPerWeek: 3)), isEmpty);
    expect(ids(const CatalogFilter(level: Level.advanced, maxMinutes: 20)), isEmpty);
  });

  test('single workouts: program-only filters hide them', () {
    final w = _w('x', 600);
    expect(matchesWorkout(w, const CatalogFilter()), isTrue);
    expect(matchesWorkout(w, const CatalogFilter(equipment: Equipment.bag, maxMinutes: 20)), isTrue);
    expect(matchesWorkout(w, const CatalogFilter(level: Level.advanced)), isFalse);
    expect(matchesWorkout(w, const CatalogFilter(maxMinutes: 5)), isFalse);
    expect(matchesWorkout(w, const CatalogFilter(goal: 'range')), isFalse);
    expect(matchesWorkout(w, const CatalogFilter(sessionsPerWeek: 3)), isFalse);
  });
}
