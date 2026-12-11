/// Loads the bundled movement library (feature 002).
library;

import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:movement_library/movement_library.dart';

Future<Library> loadLibrary(AssetBundle bundle) async =>
    Library.fromJson(jsonDecode(await bundle.loadString('assets/library/library.json')) as Map<String, dynamic>);
