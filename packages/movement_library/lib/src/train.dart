library;

import 'package:player_engine/player_engine.dart';

import 'item.dart';

/// A 3-round workout for [item] (research R8): round 1 slow, round 2 in its related
/// combinations (the move alone if it has none), round 3 free. 2 min per round, 30 s rest.
/// The titles are parameters so the app can localize them.
Workout trainWorkout(
  LibraryItem item, {
  String title = 'Train',
  List<String> roundTitles = const ['Round 1: slow', 'Round 2: combinations', 'Round 3: free'],
}) {
  Segment work(List<String> combos, (int, int) every, {String? note}) => Segment(
        kind: SegmentKind.work,
        durationS: 120,
        equipment: Equipment.shadow,
        cues: CueMode.voice,
        cueEveryS: every,
        drill: Drill(combos: combos),
        note: note,
      );
  final rest = Segment(kind: SegmentKind.rest, durationS: 30);
  final alone = [item.token];
  return Workout(
    id: 'train-${item.token}',
    title: '$title: ${item.name}',
    level: Level.beginner,
    equipment: [Equipment.shadow],
    blocks: [
      Block(title: roundTitles[0], segments: [work(alone, (12, 16), note: 'Slow. Focus on form.')]),
      Block(title: roundTitles[1], segments: [rest, work(item.related.isEmpty ? alone : item.related, (8, 12))]),
      Block(title: roundTitles[2], segments: [rest, work(alone, (15, 25))]),
    ],
  );
}
