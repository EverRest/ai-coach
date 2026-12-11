/// Joins the engine player, the clock and the platform output for one workout run.
library;

import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:player_engine/player_engine.dart';

import 'player_output.dart';
import 'session.dart';

/// The position is saved this often while the workout runs.
const _saveEveryMs = 5000;

/// A call or timed cue that is older than this when it is due is not spoken.
const _staleCueMs = 2000;

/// Everything the player screen shows.
class PlayerView {
  PlayerView(this.item, this.next, this.remainingMs, this.elapsedMs, this.totalMs);

  final TimelineItem item;
  final TimelineItem? next;
  final int remainingMs;
  final int elapsedMs;
  final int totalMs;

  SegmentKind get kind => item.segment.kind;
  String get blockTitle => item.blockTitle;
  int get rep => item.rep;
  int get repCount => item.repCount;
  Equipment? get equipment => item.segment.equipment;
  Drill? get drill => item.segment.drill;
  String? get note => item.segment.note;
  bool get partner => item.segment.partner;
}

class PlayerController extends ChangeNotifier {
  PlayerController({
    required Workout workout,
    required Clock clock,
    required PlayerOutput output,
    required Stance stance,
    required this.voiceEnabled,
    int? seed,
    this.autoTick = true,
    this.store,
    this.resumeFrom,
  }) : _out = output,
       _workout = workout,
       player = Player(expand(workout), clock, stance: stance, seed: seed ?? Random().nextInt(1 << 30));

  final Player player;
  final PlayerOutput _out;
  final Workout _workout;
  final bool voiceEnabled;

  /// Where the position is saved while the workout runs.
  final RunStore? store;

  /// Continue a saved run at the start of its segment.
  final RunState? resumeFrom;

  /// Tests set this to false and call [tick] themselves.
  final bool autoTick;

  Timer? _timer;
  StreamSubscription<void>? _interruptions;
  int _shownItem = -1;
  DateTime? _startedAt;
  DateTime? _endedAt;
  int _lastSaveMs = 0;

  PlayerState get state => player.state;

  /// A change applies to the next call, also during a pause.
  Stance get stance => player.stance;
  set stance(Stance value) {
    player.stance = value;
    notifyListeners();
  }

  Timeline get timeline => player.timeline;

  PlayerView get view {
    final pos = player.position;
    final i = pos.item.index;
    return PlayerView(
      pos.item,
      i + 1 < timeline.items.length ? timeline.items[i + 1] : null,
      pos.remainingMs,
      player.elapsedMs,
      timeline.totalMs,
    );
  }

  Future<void> start() async {
    await _out.start();
    // The user resumes by hand; a call may leave the user not ready.
    _interruptions = _out.interruptions.listen((_) {
      if (player.state == PlayerState.running) pause();
    });
    final r = resumeFrom;
    _startedAt = r?.startedAt ?? DateTime.now();
    if (r == null) {
      player.start();
    } else {
      player.start(itemIndex: r.itemIndex, activeMs: r.activeMs, completed: r.completed, skipped: r.skipped);
    }
    tick();
    if (autoTick) _timer = Timer.periodic(const Duration(milliseconds: 50), (_) => tick());
  }

  /// Plays the events that became due. Safe to call at any time.
  void tick() {
    for (final e in player.tick()) {
      _handle(e);
    }
    final changed = player.position.item.index != _shownItem;
    if (changed) _publish();
    if (player.state == PlayerState.running && (changed || player.elapsedMs - _lastSaveMs >= _saveEveryMs)) _save();
    if (player.state == PlayerState.finished) _close();
    notifyListeners();
  }

  void _handle(CueEvent e) {
    switch (e.type) {
      case CueType.phaseStart:
        final signal = switch (timeline.items[e.itemIndex].segment.kind) {
          SegmentKind.work => Signal.work,
          SegmentKind.rest => Signal.rest,
          SegmentKind.prep => null,
        };
        if (signal != null) unawaited(_out.signal(signal));
      case CueType.warning:
        unawaited(_out.signal(Signal.warning));
      case CueType.finish:
        unawaited(_out.signal(Signal.finish));
      case CueType.timed || CueType.call:
        final late = player.elapsedMs - e.atMs;
        if (voiceEnabled && late <= _staleCueMs) unawaited(_out.speak(e.text!));
    }
  }

  void pause() {
    player.pause();
    _save();
    _publish();
    notifyListeners();
  }

  void resume() {
    player.resume();
    _publish();
    notifyListeners();
  }

  void skip() {
    player.skip();
    tick();
  }

  void restartSegment() {
    player.restartSegment();
    tick();
  }

  void stop() {
    player.stop();
    _close();
    notifyListeners();
  }

  /// The run as it is now. Call it after the run ends.
  SessionDraft sessionDraft() => SessionDraft(
    workout: _workout,
    startedAt: _startedAt ?? DateTime.now(),
    endedAt: _endedAt ?? DateTime.now(),
    activeMs: player.activeMs,
    completed: player.completed,
    skipped: player.skipped,
    stopReason: player.state == PlayerState.finished ? StopReason.finished : StopReason.stopped,
  );

  void _save() {
    if (_closed) return;
    _lastSaveMs = player.elapsedMs;
    unawaited(
      store?.saveRun(
        RunState(
          workout: _workout,
          itemIndex: player.position.item.index,
          activeMs: player.activeMs,
          completed: player.completed,
          skipped: player.skipped,
          startedAt: _startedAt ?? DateTime.now(),
        ),
      ),
    );
  }

  void _publish() {
    final v = view;
    _shownItem = v.item.index;
    final durationMs = v.item.segment.durationS * 1000;
    _out.status(
      PlayerStatus(
        title: '${v.kind.name.toUpperCase()} · ${v.blockTitle}',
        playing: player.state == PlayerState.running,
        durationMs: durationMs,
        positionMs: durationMs - v.remainingMs,
      ),
    );
  }

  bool _closed = false;

  void _close() {
    if (_closed) return;
    _closed = true;
    _endedAt = DateTime.now();
    unawaited(_interruptions?.cancel());
    unawaited(store?.clearRun());
    _timer?.cancel();
    unawaited(_out.end());
  }

  @override
  void dispose() {
    _timer?.cancel();
    unawaited(_interruptions?.cancel());
    super.dispose();
  }
}
