import 'package:player_engine/player_engine.dart';
import 'package:test/test.dart';

import 'support.dart';

class FakeClock implements Clock {
  int ms = 1000; // not zero: the player must use differences only
  @override
  int get nowMs => ms;
}

void main() {
  late FakeClock clock;
  late Player player;

  setUp(() {
    clock = FakeClock();
    final w = Workout.fromJson(workout([
      block([seg(s: 60), seg(kind: 'rest', s: 20), seg(s: 5, extra: {'warning_s': 0})]),
    ]));
    player = Player(expand(w), clock);
  });

  List<(CueType, int)> tick() => player.tick().map((e) => (e.type, e.atMs)).toList();

  test('runs, pauses, resumes and finishes', () {
    expect(player.state, PlayerState.idle);
    player.start();
    expect(tick(), [(CueType.phaseStart, 0)]);
    clock.ms += 30000;
    player.pause();
    expect(player.state, PlayerState.paused);
    clock.ms += 500000;
    expect(player.elapsedMs, 30000);
    player.resume();
    clock.ms += 20000;
    expect(tick(), [(CueType.warning, 50000)]);
    expect(tick(), isEmpty, reason: 'each event once');
    clock.ms += 35000;
    expect(tick(), [(CueType.phaseStart, 60000), (CueType.phaseStart, 80000), (CueType.finish, 85000)]);
    expect(player.state, PlayerState.finished);
    expect(player.completed, [0, 1, 2]);
    expect(player.skipped, isEmpty);
    expect(player.activeMs, 85000);
  });

  test('no warning on rest or when warning_s is 0', () {
    final warnings = player.events(-1, 85000).where((e) => e.type == CueType.warning);
    expect(warnings.map((e) => e.atMs), [50000]);
  });

  test('skip and restart', () {
    player.start();
    tick();
    clock.ms += 10000;
    player.skip();
    expect(player.elapsedMs, 60000);
    expect(player.skipped, [0]);
    expect(tick(), [(CueType.phaseStart, 60000)]);
    clock.ms += 7000;
    player.restartSegment();
    expect(player.elapsedMs, 60000);
    expect(tick(), [(CueType.phaseStart, 60000)]);
    expect(player.activeMs, 17000);
  });

  test('stop from running or paused keeps the lists', () {
    player.start();
    clock.ms += 61000;
    player.stop();
    expect(player.state, PlayerState.stopped);
    expect(player.completed, [0]);
    clock.ms += 99000;
    expect(player.activeMs, 61000);
    expect(tick(), isEmpty);
  });

  test('skip while paused stays paused', () {
    player.start();
    player.pause();
    player.skip();
    clock.ms += 5000;
    expect((player.state, player.elapsedMs), (PlayerState.paused, 60000));
  });

  test('skip of the last item finishes', () {
    player.start();
    player..skip()..skip()..skip();
    expect(player.state, PlayerState.finished);
    expect(player.skipped, [0, 1, 2]);
    expect(player.completed, isEmpty);
  });

  test('starts at the beginning of a saved segment', () {
    player.start(itemIndex: 2, activeMs: 55000, completed: [0, 1], skipped: []);
    expect(player.state, PlayerState.running);
    expect(player.elapsedMs, 80000);
    expect(tick(), [(CueType.phaseStart, 80000)]);
    clock.ms += 5000;
    expect(tick(), [(CueType.finish, 85000)]);
    expect(player.activeMs, 60000);
    expect(player.completed, [0, 1, 2]);
  });

  test('keeps the saved skipped list', () {
    player.start(itemIndex: 1, activeMs: 30000, completed: [], skipped: [0]);
    clock.ms += 20000;
    tick();
    expect(player.skipped, [0]);
    expect(player.completed, [1], reason: 'the skipped segment is not completed');
  });
}
