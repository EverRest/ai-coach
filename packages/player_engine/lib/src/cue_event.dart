/// Something the app must play or say at a time in the workout.
library;

enum CueType { phaseStart, warning, timed, call, finish }

class CueEvent {
  CueEvent(this.type, this.atMs, this.itemIndex, [this.text]);

  final CueType type;
  final int atMs;
  final int itemIndex;

  /// The words to say; null for signals.
  final String? text;
}
