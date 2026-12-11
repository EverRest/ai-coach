import 'dart:convert';
import 'dart:io';

import 'package:movement_library/movement_library.dart';
import 'package:player_engine/player_engine.dart';
import 'package:yaml/yaml.dart';

const _bundle = 'app/assets/library/library.json';

/// Run from the repo root: `dart run packages/movement_library/bin/check.dart`.
void main() {
  final lines = <String>[];
  final tmp = Directory.systemTemp.createTempSync('lib_check');
  try {
    // Which YAML file holds each item.
    final files = <String, String>{
      for (final f in Directory('content/library').listSync().whereType<File>())
        if (f.path.endsWith('.yaml'))
          for (final raw in loadYaml(f.readAsStringSync()) as YamlList) '${(raw as YamlMap)['token']}': f.path,
    };
    final bundle = File(_bundle).readAsStringSync();
    // A stale bundle would hide problems in the YAML, so compare it with a fresh build.
    buildLibrary(Directory('content'), tmp);
    if (File('${tmp.path}/library/library.json').readAsStringSync() != bundle) {
      lines.add('$_bundle: -: out of date with content/, run packages/movement_library/bin/build.dart');
    }
    final library = Library.fromJson(jsonDecode(bundle) as Map<String, dynamic>);
    for (final p in check(library, tokens, (path) => File('app/$path').existsSync())) {
      lines.add('${files[p.token] ?? 'content/library'}: ${p.token}: ${p.message}');
    }
  } on FormatException catch (e) {
    lines.add('content/library: -: ${e.message}');
  } finally {
    tmp.deleteSync(recursive: true);
  }
  lines.forEach(print);
  if (lines.isNotEmpty) exitCode = 1;
}
