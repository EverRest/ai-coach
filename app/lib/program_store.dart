/// Loads the bundled programs (feature 003).
library;

import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:player_engine/player_engine.dart';

/// An invalid file is skipped and logged, so it never reaches the player.
Future<List<Program>> loadPrograms(AssetBundle bundle) async {
  final manifest = await AssetManifest.loadFromAssetBundle(bundle);
  final paths = manifest.listAssets().where((a) => a.startsWith('assets/programs/') && a.endsWith('.json')).toList()
    ..sort();
  final programs = <Program>[];
  for (final path in paths) {
    final json = jsonDecode(await bundle.loadString(path));
    final result = validateProgram(json);
    if (result.isValid) {
      programs.add(Program.fromJson(json as Map<String, dynamic>));
    } else {
      debugPrint('Skipped $path: ${result.errors.first}');
    }
  }
  return programs;
}
