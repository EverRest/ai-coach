import 'dart:convert';
import 'dart:io';

import 'package:movement_library/movement_library.dart';

/// Run from the repo root: `dart run packages/movement_library/bin/shots.dart`.
void main() {
  final json = jsonDecode(File('app/assets/library/library.json').readAsStringSync()) as Map<String, dynamic>;
  for (final s in shotList(Library.fromJson(json))) {
    print('${s.token}\t${s.name}\t${s.angles.join(',')}\t${s.lengthS} s');
  }
}
