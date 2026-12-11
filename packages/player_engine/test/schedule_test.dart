import 'package:player_engine/player_engine.dart';
import 'package:test/test.dart';

// Monday a, Wednesday b, Friday a.
const _week = Week(focus: 'f', days: ['a', null, 'b', null, 'a', null, null]);

void main() {
  test('missed days are the open workout days before today', () {
    expect(missedDays(_week, 0, {}), isEmpty);
    expect(missedDays(_week, 4, {}), [0, 2]);
    expect(missedDays(_week, 4, {0}), [2]);
    expect(missedDays(_week, 6, {0, 2, 4}), isEmpty);
  });

  test('a saved workout marks its first open day', () {
    expect(markDone(_week, {}, 'a'), {0});
    expect(markDone(_week, {0}, 'a'), {0, 4});
    expect(markDone(_week, {}, 'b'), {2});
  });

  test('an extra or unrelated session does not move the schedule', () {
    expect(markDone(_week, {0, 4}, 'a'), {0, 4});
    expect(markDone(_week, {0}, 'zz'), {0});
  });

  test('a week is complete when every workout day is done', () {
    expect(weekComplete(_week, {0, 2}), isFalse);
    expect(weekComplete(_week, {0, 2, 4}), isTrue);
  });

  test('a week review moves on, repeats, or completes the program', () {
    expect(reviewWeek(0, 4, repeat: false), (week: 1, completed: false));
    expect(reviewWeek(1, 4, repeat: true), (week: 1, completed: false));
    expect(reviewWeek(3, 4, repeat: false), (week: 3, completed: true));
    expect(reviewWeek(3, 4, repeat: true), (week: 3, completed: false));
  });
}
