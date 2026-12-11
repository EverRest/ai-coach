import 'package:player_engine/player_engine.dart';

Workout _w(String id, String title) => Workout(
  id: id,
  title: title,
  level: Level.beginner,
  blocks: [
    Block(title: 'B', segments: [Segment(kind: SegmentKind.work, durationS: 120)]),
  ],
);

/// Monday "Jab day", Wednesday "Move day".
Program testProgram() => Program(
  id: 't',
  title: 'Test program',
  author: 'editorial',
  description: 'd',
  level: Level.beginner,
  goal: 'g',
  workouts: {'t-a': _w('t-a', 'Jab day'), 't-b': _w('t-b', 'Move day')},
  weeks: [
    const Week(focus: 'Keep your balance', days: ['t-a', null, 't-b', null, null, null, null]),
  ],
);
