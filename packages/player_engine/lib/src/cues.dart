/// Voice cues of one work segment (research R9). A pure function of its inputs,
/// so pause, resume and tests see the same list.
library;

import 'dart:math';

import 'cue_event.dart';
import 'settings_types.dart';
import 'speech.dart';
import 'timeline.dart';
import 'workout.dart';

/// No random call starts in this time before the segment ends.
const _quietEndMs = 2000;

/// A random call this close to a signal or a timed cue is dropped.
const _clearanceMs = 1500;

List<CueEvent> buildCues(TimelineItem item, int seed, Stance stance) {
  final s = item.segment;
  if (s.kind != SegmentKind.work || s.cues != CueMode.voice) return const [];

  final out = [
    for (final c in s.cueScript)
      CueEvent(CueType.timed, item.startMs + c.atS * 1000, item.index, c.say),
  ];

  final every = s.cueEveryS;
  final source = _source(s);
  if (every != null && source.isNotEmpty) {
    final signals = [
      item.startMs,
      item.endMs,
      if (s.warningS > 0 && s.warningS < s.durationS) item.endMs - s.warningS * 1000,
      for (final timed in out) timed.atMs,
    ];
    final random = Random(seed * 1000003 + item.index);
    final (min, max) = every;
    var at = item.startMs;
    while (true) {
      at += min * 1000 + random.nextInt((max - min) * 1000 + 1);
      final combo = source[random.nextInt(source.length)];
      if (at > item.endMs - _quietEndMs) break;
      if (signals.any((signal) => (signal - at).abs() < _clearanceMs)) continue;
      final text = speakCombo(combo, stance);
      if (text != null) out.add(CueEvent(CueType.call, at, item.index, text));
    }
  }
  return out..sort((a, b) => a.atMs.compareTo(b.atMs));
}

/// The pool wins over the drill's combos, which win over its punches.
List<String> _source(Segment s) {
  final pool = s.cuePool;
  final fromPool = [...?pool?.combos, ...?pool?.directions, ...?pool?.rhythm];
  if (fromPool.isNotEmpty) return fromPool;
  return s.drill?.combos ?? s.drill?.punches ?? const [];
}
