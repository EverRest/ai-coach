import 'dart:convert';
import 'dart:io';

import 'package:test/test.dart';

Future<String> run(List<String> args, [String stdin = '']) async {
  final p = await Process.start(Platform.resolvedExecutable, ['run', 'bin/validate.dart', ...args]);
  p.stdin.write(stdin);
  await p.stdin.close();
  final out = await p.stdout.transform(utf8.decoder).join();
  expect(await p.exitCode, 0);
  return out;
}

Map<String, dynamic> workout(Map<String, dynamic> segment) => {
      'version': 1,
      'id': 'w',
      'title': 'W',
      'level': 'beginner',
      'blocks': [
        {'title': 'B', 'segments': [segment]},
      ],
    };

void main() {
  test('one result for each workout, in order', () async {
    final input = [
      workout({'kind': 'work', 'duration_s': 60}),
      workout({'kind': 'work'}),
      workout({'kind': 'work', 'duration_s': 60, 'drill': {'punches': ['superman']}}),
    ];
    final out = jsonDecode(await run([], jsonEncode(input))) as List<dynamic>;
    expect(out, hasLength(3));
    expect(out[0], {'errors': <Object>[], 'warnings': <Object>[]});
    expect((out[1]['errors'] as List).single['path'], 'blocks[0].segments[0].duration_s');
    expect(out[2]['errors'], isEmpty);
    expect((out[2]['warnings'] as List).single['message'], 'unknown token "superman"');
  });

  test('--vocabulary lists the tokens', () async {
    final out = await run(['--vocabulary']);
    expect(out, contains('1 (punches): Jab\n'));
    expect(out, contains('pivots_shifts'));
  });
}
