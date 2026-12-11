import 'dart:async';

import 'package:ai_coach/player_controller.dart';
import 'package:ai_coach/player_output.dart';
import 'package:ai_coach/session.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:player_engine/player_engine.dart';

class FakeClock implements Clock {
  @override
  int nowMs = 5000;
}

class FakeOutput implements PlayerOutput {
  final interrupt = StreamController<void>.broadcast();
  @override
  Stream<void> get interruptions => interrupt.stream;
  final log = <String>[];
  final statuses = <PlayerStatus>[];

  @override
  Future<void> start() async => log.add('start');
  @override
  Future<void> signal(Signal s) async => log.add('signal:${s.name}');
  @override
  Future<void> speak(String text) async => log.add('say:$text');
  @override
  void status(PlayerStatus s) => statuses.add(s);
  @override
  Future<void> end() async => log.add('end');
}

Workout workout({Map<String, dynamic> workExtra = const {}}) => Workout.fromJson({
  'version': 1,
  'id': 'w',
  'title': 'W',
  'level': 'beginner',
  'blocks': [
    {
      'title': 'Get ready',
      'segments': [
        {'kind': 'prep', 'duration_s': 5},
      ],
    },
    {
      'title': 'Rounds',
      'repeat': 2,
      'rest_between_s': 10,
      'segments': [
        {'kind': 'work', 'duration_s': 30, 'equipment': 'bag', 'note': 'n', 'warning_s': 5, ...workExtra},
      ],
    },
  ],
});

void main() {
  late FakeClock clock;
  late FakeOutput out;

  PlayerController make({
    Map<String, dynamic> workExtra = const {},
    bool voice = true,
    Stance stance = Stance.orthodox,
  }) => PlayerController(
    workout: workout(workExtra: workExtra),
    clock: clock,
    output: out,
    stance: stance,
    voiceEnabled: voice,
    seed: 1,
    autoTick: false,
  );

  setUp(() {
    clock = FakeClock();
    out = FakeOutput();
  });

  List<String> advance(PlayerController c, int ms) {
    out.log.clear();
    clock.nowMs += ms;
    c.tick();
    return [...out.log];
  }

  /// Advances like the real timer: one tick every 50 ms.
  List<String> run(PlayerController c, int ms) {
    out.log.clear();
    for (var t = 0; t < ms; t += 50) {
      clock.nowMs += 50;
      c.tick();
    }
    return [...out.log];
  }

  test('plays each signal once, also over pause and resume', () async {
    final c = make();
    await c.start();
    expect(out.log, ['start'], reason: 'the prep phase has no signal');
    expect(advance(c, 5000), ['signal:work']);
    expect(advance(c, 24999), isEmpty);
    expect(advance(c, 1), ['signal:warning'], reason: '5 s before the end of the 30 s round');
    c.pause();
    clock.nowMs += 60000;
    c.resume();
    expect(advance(c, 0), isEmpty);
    expect(advance(c, 5000), ['signal:rest']);
    expect(advance(c, 10000), ['signal:work']);
    expect(advance(c, 25000), ['signal:warning']);
    expect(advance(c, 5000), ['signal:finish', 'end']);
    expect(c.state, PlayerState.finished);
  });

  test('exposes the screen data', () async {
    final c = make();
    await c.start();
    advance(c, 7000);
    final v = c.view;
    expect(v.kind, SegmentKind.work);
    expect((v.blockTitle, v.rep, v.repCount, v.remainingMs), ('Rounds', 1, 2, 28000));
    expect((v.equipment, v.note, v.partner), (Equipment.bag, 'n', false));
    expect(v.next!.segment.kind, SegmentKind.rest);
    expect(v.totalMs, 75000);
    expect(v.elapsedMs, 7000);
  });

  test('speaks calls with the stance, and not when voice is off', () async {
    final extra = {
      'cues': 'voice',
      'cue_every_s': [4, 7],
      'drill': {
        'punches': ['3'],
      },
      'warning_s': 0,
    };
    var c = make(workExtra: extra, stance: Stance.southpaw);
    await c.start();
    expect(run(c, 5000 + 7000).where((l) => l.startsWith('say:')), ['say:right hook']);

    out.log.clear();
    c = make(workExtra: extra, voice: false);
    await c.start();
    expect(run(c, 5000 + 7000).where((l) => l.startsWith('say:')), isEmpty);
  });

  test('drops a call that is late after a stall, but keeps the signal', () async {
    final extra = {
      'cues': 'voice',
      'cue_every_s': [4, 7],
      'drill': {
        'punches': ['2'],
      },
      'warning_s': 0,
    };
    final c = make(workExtra: extra);
    await c.start();
    final log = advance(c, 5000 + 12000);
    expect(log, contains('signal:work'));
    expect(log.where((l) => l.startsWith('say:')).length, lessThanOrEqualTo(1));
  });

  test('skip and stop', () async {
    final c = make();
    await c.start();
    advance(c, 1000);
    out.log.clear();
    c.skip();
    expect(out.log, ['signal:work'], reason: 'the next phase starts at once');
    c.stop();
    expect(out.log, contains('end'));
    expect(c.state, PlayerState.stopped);
    expect(c.player.skipped, [0]);
  });

  test('publishes the lock screen status on item changes and pause', () async {
    final c = make();
    await c.start();
    expect(out.statuses.last.title, contains('Get ready'));
    advance(c, 5000);
    expect(out.statuses.last.title, allOf(contains('WORK'), contains('Rounds')));
    expect(out.statuses.last.playing, isTrue);
    c.pause();
    expect(out.statuses.last.playing, isFalse);
  });

  test('describes the run as a session draft', () async {
    final c = make();
    await c.start();
    run(c, 20000);
    c.skip();
    run(c, 1000);
    c.stop();
    final d = c.sessionDraft();
    expect(d.stopReason, StopReason.stopped);
    expect(d.workout.id, 'w');
    expect(d.completed, [0], reason: 'the prep ended, then the first round was skipped');
    expect(d.skipped, [1]);
    expect(d.activeMs, 21000, reason: 'the skipped rest of the round is not counted');
    expect(d.endedAt.isBefore(d.startedAt), isFalse);
  });

  test('finishing gives a finished draft', () async {
    final c = make();
    await c.start();
    run(c, 75000);
    expect(c.sessionDraft().stopReason, StopReason.finished);
    expect(c.sessionDraft().completed, [0, 1, 2, 3]);
  });

  test('a stance change during a pause applies to the next call', () async {
    final extra = {
      'cues': 'voice',
      'cue_every_s': [4, 7],
      'drill': {
        'punches': ['3'],
      },
      'warning_s': 0,
    };
    final c = make(workExtra: extra);
    await c.start();
    expect(run(c, 5000 + 7000).where((l) => l.startsWith('say:')), ['say:left hook']);
    c.pause();
    c.stance = Stance.southpaw;
    c.resume();
    expect(c.stance, Stance.southpaw);
    final said = run(c, 8000).where((l) => l.startsWith('say:'));
    expect(said, isNotEmpty);
    expect(said.toSet(), {'say:right hook'});
  });

  test('an audio interruption pauses and does not resume by itself', () async {
    final c = make();
    await c.start();
    run(c, 7000);
    out.interrupt.add(null);
    await Future<void>.delayed(Duration.zero);
    expect(c.state, PlayerState.paused);
    final at = c.player.elapsedMs;
    run(c, 20000);
    expect(c.state, PlayerState.paused);
    expect(c.player.elapsedMs, at);
    expect(out.statuses.last.playing, isFalse);
    c.resume();
    expect(c.state, PlayerState.running);

    c.stop();
    out.interrupt.add(null);
    await Future<void>.delayed(Duration.zero);
    expect(c.state, PlayerState.stopped, reason: 'an interruption after the end does nothing');
  });
}
