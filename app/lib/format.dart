/// Text helpers for the screens.
library;

/// `m:ss`, or `h:mm:ss` from one hour. A countdown shows the whole second that is running.
String formatClock(int ms) {
  final total = (ms + 999) ~/ 1000;
  final h = total ~/ 3600, m = total % 3600 ~/ 60, s = total % 60;
  final ss = s.toString().padLeft(2, '0');
  return h > 0 ? '$h:${m.toString().padLeft(2, '0')}:$ss' : '$m:$ss';
}
