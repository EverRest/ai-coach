import 'package:player_engine/player_engine.dart';
import 'package:test/test.dart';

Program _p(String id, {Level level = Level.beginner, bool bag = false, int days = 3, String style = 's'}) => Program(
      id: id,
      title: id,
      author: 'editorial',
      description: 'd',
      level: level,
      goal: 'g',
      styleTags: [style],
      equipment: [Equipment.shadow, if (bag) Equipment.bag],
      workouts: const {},
      weeks: [Week(focus: 'f', days: [for (var d = 0; d < 7; d++) d < days ? 'w' : null])],
    );

List<String> _ids(List<Program> programs, Profile profile) => [for (final p in suggestPrograms(programs, profile)) p.id];

void main() {
  const me = Profile(level: Level.intermediate, equipment: {}, sessionsPerWeek: 3);

  test('drops programs above the level', () {
    expect(_ids([_p('hard', level: Level.advanced), _p('ok')], me), ['ok']);
  });

  test('ranks by equipment, then sessions, then style', () {
    final programs = [_p('needsBag', bag: true), _p('fiveDays', days: 5), _p('other'), _p('mine', style: 'angles')];
    const profile = Profile(level: Level.intermediate, equipment: {}, sessionsPerWeek: 3, style: 'angles');
    expect(_ids(programs, profile), ['mine', 'other', 'fiveDays']);
  });

  test('a user with a bag is not penalised for a bag program', () {
    const profile = Profile(level: Level.beginner, equipment: {Equipment.bag}, sessionsPerWeek: 3);
    expect(_ids([_p('bag', bag: true), _p('five', days: 5)], profile), ['bag', 'five']);
  });
}
