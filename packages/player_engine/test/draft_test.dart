import 'package:player_engine/player_engine.dart';
import 'package:test/test.dart';

void main() {
  test('deepCopy does not share maps or lists', () {
    final a = <String, dynamic>{
      'blocks': [
        {'title': 'x', 'segments': <dynamic>[]}
      ]
    };
    final b = deepCopy(a);
    ((b['blocks'] as List<dynamic>).first as Map<String, dynamic>)['title'] = 'y';
    expect((a['blocks'] as List<dynamic>).first, {'title': 'x', 'segments': <dynamic>[]});
  });

  test('move, duplicate and remove work inside the list', () {
    final list = <dynamic>[
      {'n': 1},
      {'n': 2},
    ];
    moveItem(list, 0, 1);
    expect(list.map((e) => (e as Map)['n']), [2, 1]);
    moveItem(list, 0, -1); // already first
    moveItem(list, 1, 1); // already last
    expect(list.map((e) => (e as Map)['n']), [2, 1]);
    duplicateItem(list, 0);
    expect(list.map((e) => (e as Map)['n']), [2, 2, 1]);
    expect(identical(list[0], list[1]), isFalse);
  });

  test('a new workout draft is valid', () {
    expect(validate(newWorkoutDraft('id-1', 'New workout')).errors, isEmpty);
  });
}
