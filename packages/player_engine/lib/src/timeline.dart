/// A workout expanded into a flat list of timed items.
library;

import 'workout.dart';

class TimelineItem {
  TimelineItem({
    required this.index,
    required this.blockIndex,
    required this.blockTitle,
    required this.rep,
    required this.repCount,
    required this.segment,
    required this.startMs,
  });

  final int index;
  final int blockIndex;
  final String blockTitle;

  /// 1-based repetition of the block.
  final int rep;
  final int repCount;
  final Segment segment;
  final int startMs;

  int get endMs => startMs + segment.durationS * 1000;
}

class Position {
  Position(this.item, this.remainingMs, {required this.finished});

  final TimelineItem item;
  final int remainingMs;
  final bool finished;
}

class Timeline {
  Timeline(this.items);

  /// Never empty for a valid workout.
  final List<TimelineItem> items;

  int get totalMs => items.last.endMs;

  Position positionAt(int elapsedMs) {
    if (elapsedMs >= totalMs) return Position(items.last, 0, finished: true);
    var low = 0, high = items.length - 1;
    while (low < high) {
      final mid = (low + high) ~/ 2;
      if (elapsedMs < items[mid].endMs) {
        high = mid;
      } else {
        low = mid + 1;
      }
    }
    return Position(items[low], items[low].endMs - elapsedMs, finished: false);
  }
}

Timeline expand(Workout workout) {
  final items = <TimelineItem>[];
  var start = 0;
  for (final (blockIndex, block) in workout.blocks.indexed) {
    for (var rep = 1; rep <= block.repeat; rep++) {
      final rest = block.restBetweenS;
      for (final segment in [
        ...block.segments,
        if (rest != null && rep < block.repeat)
          Segment(kind: SegmentKind.rest, durationS: rest, warningS: 0),
      ]) {
        final item = TimelineItem(
          index: items.length,
          blockIndex: blockIndex,
          blockTitle: block.title,
          rep: rep,
          repCount: block.repeat,
          segment: segment,
          startMs: start,
        );
        items.add(item);
        start = item.endMs;
      }
    }
  }
  return Timeline(items);
}
