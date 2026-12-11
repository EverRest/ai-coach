import 'dart:io';

import 'package:movement_library/movement_library.dart';

/// Run from the repo root: `dart run packages/movement_library/bin/build.dart`.
void main() {
  try {
    buildLibrary(Directory('content'), Directory('app/assets'));
  } on FormatException catch (e) {
    stderr.writeln(e.message);
    exit(1);
  }
}
