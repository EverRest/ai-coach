/// Player state machine. The position comes only from elapsed time (research R1),
/// so no error accumulates between ticks.
library;

import 'cue_event.dart';
import 'cues.dart';
import 'settings_types.dart';
import 'timeline.dart';
import 'workout.dart';

/// A monotonic clock.
abstract interface class Clock {
  int get nowMs;
}

class StopwatchClock implements Clock {
  final _watch = Stopwatch()..start();

  @override
  int get nowMs => _watch.elapsedMilliseconds;
}

enum PlayerState { idle, running, paused, finished, stopped }

class Player {
  Player(this.timeline, this._clock, {this.stance = Stance.orthodox, this.seed = 0});

  /// Used for the text of calls; may change during a pause.
  Stance stance;

  /// Fixes the random call times and choices.
  final int seed;

  final Timeline timeline;
  final Clock _clock;

  var _state = PlayerState.idle;
  int _position = 0; // elapsed at the last resume or jump
  int _resumedAt = 0; // clock time at the last resume or jump
  int _active = 0; // trained time before the last resume or jump
  int _cursor = -1; // events up to and including this time are delivered
  final _completed = <int>{};
  final _skipped = <int>{};

  PlayerState get state => _state;
  bool get _running => _state == PlayerState.running;
  int get _sinceResume => _running ? _clock.nowMs - _resumedAt : 0;

  int get elapsedMs {
    final e = _position + _sinceResume;
    return e > timeline.totalMs ? timeline.totalMs : e;
  }

  /// Time trained, without pauses and skipped parts.
  int get activeMs => _active + (elapsedMs - _position);

  Position get position => timeline.positionAt(elapsedMs);
  List<int> get completed => _completed.toList()..sort();
  List<int> get skipped => _skipped.toList()..sort();

  /// Events with `fromMs < atMs <= toMs`, in time order.
  List<CueEvent> events(int fromMs, int toMs) {
    final out = <CueEvent>[];
    void addCue(CueEvent e) {
      if (e.atMs > fromMs && e.atMs <= toMs) out.add(e);
    }

    void add(CueType type, int at, int index) => addCue(CueEvent(type, at, index));

    for (final item in timeline.items) {
      if (item.startMs > toMs) break;
      if (item.endMs <= fromMs) continue;
      add(CueType.phaseStart, item.startMs, item.index);
      final s = item.segment;
      if (s.kind == SegmentKind.work && s.warningS > 0 && s.warningS < s.durationS) {
        add(CueType.warning, item.endMs - s.warningS * 1000, item.index);
      }
      buildCues(item, seed, stance).forEach(addCue);
    }
    add(CueType.finish, timeline.totalMs, timeline.items.length - 1);
    // signals first when a signal and a cue share a time
    return out..sort((a, b) => a.atMs != b.atMs ? a.atMs - b.atMs : a.type.index - b.type.index);
  }

  /// Starts at the beginning of [itemIndex]. The other values restore a saved run.
  void start({int itemIndex = 0, int activeMs = 0, Iterable<int> completed = const [], Iterable<int> skipped = const []}) {
    if (_state != PlayerState.idle) return;
    _position = timeline.items[itemIndex].startMs;
    _cursor = _position - 1;
    _active = activeMs;
    _completed.addAll(completed);
    _skipped.addAll(skipped);
    _resumedAt = _clock.nowMs;
    _state = PlayerState.running;
  }

  /// Returns the events that became due since the last call and updates the state.
  List<CueEvent> tick() {
    if (!_running) return const [];
    final now = elapsedMs;
    final due = events(_cursor, now);
    _cursor = now;
    _markCompleted(now);
    if (now >= timeline.totalMs) _freeze(PlayerState.finished);
    return due;
  }

  void pause() {
    if (_running) _freeze(PlayerState.paused);
  }

  void resume() {
    if (_state != PlayerState.paused) return;
    _resumedAt = _clock.nowMs;
    _state = PlayerState.running;
  }

  void stop() {
    if (_running || _state == PlayerState.paused) _freeze(PlayerState.stopped);
  }

  void skip() {
    if (!_running && _state != PlayerState.paused) return;
    _markCompleted(elapsedMs);
    final item = position.item;
    _skipped.add(item.index);
    _jump(item.endMs);
    if (item.endMs >= timeline.totalMs) _state = PlayerState.finished;
  }

  void restartSegment() {
    if (!_running && _state != PlayerState.paused) return;
    _jump(position.item.startMs);
  }

  void _markCompleted(int now) {
    for (final item in timeline.items) {
      if (item.endMs > now) break;
      if (!_skipped.contains(item.index)) _completed.add(item.index);
    }
  }

  void _jump(int to) {
    _active = activeMs;
    _position = to;
    _resumedAt = _clock.nowMs;
    _cursor = to - 1;
  }

  void _freeze(PlayerState next) {
    final now = elapsedMs;
    _markCompleted(now);
    _active = activeMs;
    _position = now;
    _state = next;
  }
}
