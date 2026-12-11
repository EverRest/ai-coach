/// Validator for the import server: the same rules as the player (specs/004 research.md).
/// stdin: a JSON list of workouts. stdout: `[{errors, warnings}]`, each `{path, message}`.
library;

import 'dart:convert';
import 'dart:io';

import 'package:player_engine/player_engine.dart';

Future<void> main(List<String> args) async {
  if (args.contains('--vocabulary')) {
    for (final t in tokens) {
      stdout.writeln('${t.id} (${t.category}): ${t.name}');
    }
    return;
  }
  List<Map<String, String>> issues(List<Issue> list) =>
      [for (final i in list) {'path': i.path, 'message': i.message}];
  final input = jsonDecode(await utf8.decoder.bind(stdin).join()) as List<dynamic>;
  stdout.write(jsonEncode([
    for (final w in input)
      if (validate(w) case final r) {'errors': issues(r.errors), 'warnings': issues(r.warnings)},
  ]));
}
