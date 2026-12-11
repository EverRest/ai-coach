import 'dart:convert';
import 'dart:io';

import 'package:player_engine/player_engine.dart';
import 'package:test/test.dart';

Map<String, dynamic> _workout(String id) => {
      'version': 1,
      'id': id,
      'title': 'W $id',
      'level': 'beginner',
      'blocks': [
        {
          'title': 'B',
          'segments': [
            {'kind': 'work', 'duration_s': 60}
          ]
        }
      ],
    };

Map<String, dynamic> _program() => {
      'version': 1,
      'id': 'p',
      'title': 'P',
      'author': 'editorial',
      'description': 'd',
      'level': 'beginner',
      'goal': 'g',
      'workouts': {'p-a': _workout('p-a')},
      'weeks': [
        {
          'focus': 'f',
          'criteria': ['c'],
          'days': ['p-a', null, null, null, null, null, null],
        }
      ],
    };

List<String> _errors(Map<String, dynamic> p) => [for (final e in validateProgram(p).errors) e.toString()];

void main() {
  test('a valid program reads into the model', () {
    expect(_errors(_program()), isEmpty);
    final p = Program.fromJson(_program());
    expect(p.id, 'p');
    expect(p.level, Level.beginner);
    expect(p.workouts['p-a']!.title, 'W p-a');
    expect(p.weeks.single.focus, 'f');
    expect(p.weeks.single.criteria, ['c']);
    expect(p.weeks.single.days, ['p-a', null, null, null, null, null, null]);
  });

  test('reports missing and unknown fields', () {
    expect(_errors(_program()..remove('goal')), contains('goal: is required'));
    expect(_errors(_program()..['extra'] = 1), contains('extra: unknown field'));
    expect(_errors(_program()..['version'] = 2), contains('version: must be 1'));
    expect(_errors(_program()..['author'] = 'x'), isNotEmpty);
    expect(validateProgram('nope').isValid, isFalse);
  });

  test('checks weeks and days', () {
    Map<String, dynamic> withDays(List<Object?> days) =>
        _program()..['weeks'] = [{'focus': 'f', 'days': days}];
    expect(_errors(withDays(['p-a'])), contains('weeks[0].days: needs exactly 7 days'));
    expect(_errors(withDays(List.filled(7, null))), contains('weeks[0].days: needs at least one workout'));
    expect(_errors(withDays(['zz', null, null, null, null, null, null])),
        contains('weeks[0].days[0]: unknown workout "zz"'));
    expect(_errors(_program()..['weeks'] = <Object>[]), contains('weeks: needs 1 to 16 weeks'));
  });

  test('validates every embedded workout and its key', () {
    final bad = _program()..['workouts'] = {'p-a': _workout('p-a')..['level'] = 'x'};
    expect(_errors(bad).single, startsWith('workouts.p-a.level:'));
    final key = _program()..['workouts'] = {'p-a': _workout('other')};
    expect(_errors(key), contains('workouts.p-a.id: must equal the map key'));
  });

  test('the bundled programs are valid', () {
    final files = Directory('../../app/assets/programs').listSync().whereType<File>().where((f) => f.path.endsWith('.json'));
    expect(files, isNotEmpty);
    for (final f in files) {
      final json = jsonDecode(f.readAsStringSync()) as Map<String, dynamic>;
      expect(_errors(json), isEmpty, reason: f.path);
      for (final w in (json['workouts'] as Map<String, dynamic>).values) {
        expect(validate(w).warnings, isEmpty, reason: f.path);
      }
    }
  });
}
