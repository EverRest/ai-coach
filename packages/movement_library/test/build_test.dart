import 'dart:convert';
import 'dart:io';

import 'package:movement_library/movement_library.dart';
import 'package:test/test.dart';

void main() {
  late Directory content, assets;

  setUp(() {
    final tmp = Directory.systemTemp.createTempSync('lib_build');
    content = Directory('${tmp.path}/content')..createSync();
    Directory('${content.path}/library').createSync();
    assets = Directory('${tmp.path}/assets')..createSync();
    addTearDown(() => tmp.deleteSync(recursive: true));
    File('${content.path}/library/punches.yaml').writeAsStringSync('''
- token: "1"
  category: punches
  name: Jab
  summary: Straight lead punch.
  steps:
    - Extend the {lead} hand.
- token: "2"
  category: punches
  name: Cross
  summary: Straight rear punch.
  steps:
    - Turn the {rear} hip.
''');
  });

  test('compiles YAML to library.json', () {
    buildLibrary(content, assets);
    final json = jsonDecode(File('${assets.path}/library/library.json').readAsStringSync()) as Map<String, dynamic>;
    final lib = Library.fromJson(json);
    expect(lib.items.map((i) => i.token), ['1', '2']);
    expect(json['locale'], 'en');
  });

  test('finds clips by folder, copies them and records the asset path', () {
    Directory('${content.path}/clips').createSync();
    File('${content.path}/clips/1_front.mp4').writeAsBytesSync([1, 2, 3]);
    buildLibrary(content, assets);
    final json = jsonDecode(File('${assets.path}/library/library.json').readAsStringSync()) as Map<String, dynamic>;
    final jab = Library.fromJson(json).byToken('1')!;
    expect(jab.clips, {'front': 'assets/clips/1_front.mp4'});
    expect(File('${assets.path}/clips/1_front.mp4').readAsBytesSync(), [1, 2, 3]);
    expect(Library.fromJson(json).byToken('2')!.clips, isEmpty);
  });

  test('an invalid item stops the build', () {
    File('${content.path}/library/bad.yaml').writeAsStringSync('- {token: x}');
    expect(() => buildLibrary(content, assets), throwsFormatException);
  });
}
