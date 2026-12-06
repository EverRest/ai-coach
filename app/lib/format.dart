/// Text helpers for the screens.
library;

import 'package:player_engine/player_engine.dart';

/// `m:ss`, or `h:mm:ss` from one hour. A countdown shows the whole second that is running.
String formatClock(int ms) {
  final total = (ms + 999) ~/ 1000;
  final h = total ~/ 3600, m = total % 3600 ~/ 60, s = total % 60;
  final ss = s.toString().padLeft(2, '0');
  return h > 0 ? '$h:${m.toString().padLeft(2, '0')}:$ss' : '$m:$ss';
}

/// One label per punch, per combination or for the exercise.
List<String> drillLabels(Drill d) => [
      for (final p in d.punches ?? const <String>[]) tokenLabel(p),
      for (final c in d.combos ?? const <String>[]) c.split('-').map(tokenLabel).join(' → '),
      if (d.exercise != null) tokenLabel(d.exercise!),
    ];
