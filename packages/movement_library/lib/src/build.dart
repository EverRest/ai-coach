library;

import 'dart:convert';
import 'dart:io';

import 'package:yaml/yaml.dart';

import 'library.dart';

const clipAngles = ['front', 'side'];

/// Compiles `content/library/*.yaml` into `<assets>/library/library.json`.
/// A clip `content/clips/<token>_<angle>.mp4` is copied to `<assets>/clips/` and linked.
/// Throws [FormatException] on an invalid item.
void buildLibrary(Directory content, Directory assets) {
  final files = Directory('${content.path}/library')
      .listSync()
      .whereType<File>()
      .where((f) => f.path.endsWith('.yaml'))
      .toList()
    ..sort((a, b) => a.path.compareTo(b.path));
  final items = <Map<String, dynamic>>[
    for (final f in files)
      for (final raw in loadYaml(f.readAsStringSync()) as YamlList)
        jsonDecode(jsonEncode(raw)) as Map<String, dynamic>,
  ];
  for (final item in items) {
    final clips = <String, String>{};
    for (final angle in clipAngles) {
      final src = File('${content.path}/clips/${item['token']}_$angle.mp4');
      if (!src.existsSync()) continue;
      final rel = 'assets/clips/${item['token']}_$angle.mp4';
      File('${assets.path}/${rel.substring('assets/'.length)}')
        ..createSync(recursive: true)
        ..writeAsBytesSync(src.readAsBytesSync());
      clips[angle] = rel;
    }
    if (clips.isNotEmpty) item['clips'] = clips;
  }
  final json = {'version': 1, 'locale': 'en', 'items': items};
  Library.fromJson(json); // validates every item and rejects duplicates
  File('${assets.path}/library/library.json')
    ..createSync(recursive: true)
    ..writeAsStringSync(const JsonEncoder.withIndent(' ').convert(json));
}
