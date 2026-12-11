import 'package:ai_coach/db.dart';
import 'package:ai_coach/player_controller.dart';
import 'package:ai_coach/player_output.dart';
import 'package:ai_coach/session.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:player_engine/player_engine.dart';

class FakeClock implements Clock {
  @override
  int nowMs = 0;
}

class NoOutput implements PlayerOutput {
  @override
  Stream<void> get interruptions => const Stream.empty();

  @override
  Future<void> start() async {}
  @override
  Future<void> signal(Signal s) async {}
  @override
  Future<void> speak(String text) async {}
  @override
  void status(PlayerStatus s) {}
  @override
  Future<void> end() async {}
}

class FakeStore implements RunStore {
  final saved = <RunState>[];
  var cleared = 0;
  @override
  Future<void> saveRun(RunState s) async => saved.add(s);
  @override
  Future<void> clearRun() async => cleared++;
}

Workout workout() => Workout.fromJson({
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
        {'kind': 'work', 'duration_s': 30},
      ],
    },
  ],
});

RunState state({int item = 3, DateTime? startedAt}) => RunState(
  workout: workout(),
  itemIndex: item,
  activeMs: 50000,
  completed: [0, 1],
  skipped: [2],
  startedAt: startedAt ?? DateTime.utc(2026, 12, 6, 10),
);

void main() {
  group('database', () {
    late AppDb db;
    setUp(() => db = AppDb(NativeDatabase.memory()));
    tearDown(() => db.close());

    test('stores one run and returns it', () async {
      expect(await db.loadRun(), isNull);
      await db.saveRun(state(item: 1));
      await db.saveRun(state(item: 3));
      final r = (await db.loadRun())!;
      expect((r.itemIndex, r.activeMs), (3, 50000));
      expect(r.completed, [0, 1]);
      expect(r.skipped, [2]);
      expect(r.workout.id, 'w');
      expect(r.startedAt.isAtSameMomentAs(DateTime.utc(2026, 12, 6, 10)), isTrue);
    });

    test('drops a run older than 12 hours', () async {
      await db.saveRun(state());
      final now = DateTime.now();
      expect(await db.loadRun(now: now.add(const Duration(hours: 11))), isNotNull);
      expect(await db.loadRun(now: now.add(const Duration(hours: 13))), isNull);
      expect(await db.loadRun(), isNull, reason: 'the old run was deleted');
    });

    test('clears the run', () async {
      await db.saveRun(state());
      await db.clearRun();
      expect(await db.loadRun(), isNull);
    });
  });

  group('controller', () {
    late FakeClock clock;
    late FakeStore store;
    setUp(() {
      clock = FakeClock();
      store = FakeStore();
    });

    PlayerController make({RunState? resumeFrom}) => PlayerController(
      workout: workout(),
      clock: clock,
      output: NoOutput(),
      stance: Stance.orthodox,
      voiceEnabled: false,
      store: store,
      resumeFrom: resumeFrom,
      autoTick: false,
    );

    void run(PlayerController c, int ms) {
      for (var t = 0; t < ms; t += 50) {
        clock.nowMs += 50;
        c.tick();
      }
    }

    test('saves on each segment change and every 5 seconds', () async {
      final c = make();
      await c.start();
      expect(store.saved.map((s) => s.itemIndex), [0], reason: 'at the start');
      run(c, 4900);
      expect(store.saved, hasLength(1));
      run(c, 100);
      expect(store.saved.map((s) => s.itemIndex), [0, 1], reason: 'the segment changes at 5 s');
      run(c, 10000);
      expect(store.saved.last.itemIndex, 1);
      expect(store.saved.last.activeMs, closeTo(15000, 50));
      final before = store.saved.length;
      run(c, 4000);
      expect(store.saved.length, before, reason: 'less than 5 s since the last save');
    });

    test('saves on pause', () async {
      final c = make();
      await c.start();
      run(c, 2000);
      final before = store.saved.length;
      c.pause();
      expect(store.saved.length, before + 1);
      expect(store.saved.last.activeMs, closeTo(2000, 50));
    });

    test('clears when the run ends', () async {
      final c = make();
      await c.start();
      run(c, 75000);
      expect(c.state, PlayerState.finished);
      expect(store.cleared, 1);
      final saves = store.saved.length;
      run(c, 5000);
      expect(store.saved.length, saves, reason: 'nothing is saved after the end');

      final c2 = make();
      await c2.start();
      c2.stop();
      expect(store.cleared, 2);
    });

    test('resumes at the start of the saved segment', () async {
      final c = make(resumeFrom: state(item: 3));
      await c.start();
      expect(c.view.item.index, 3);
      expect(c.view.remainingMs, 30000);
      run(c, 1000);
      final d = c.sessionDraft();
      expect(d.activeMs, closeTo(51000, 50));
      expect(d.skipped, [2]);
      expect(d.startedAt.isAtSameMomentAs(DateTime.utc(2026, 12, 6, 10)), isTrue);
    });
  });
}
