/// An output that plays nothing. Tests use it; the app uses AudioOutput.
library;

import 'package:flutter/foundation.dart';

import 'player_output.dart';

class SilentOutput implements PlayerOutput {
  @override
  Stream<void> get interruptions => const Stream.empty();

  @override
  Future<void> start() async {}

  @override
  Future<void> signal(Signal signal) async => debugPrint('signal ${signal.name}');

  @override
  Future<void> speak(String text) async => debugPrint('say "$text"');

  @override
  void status(PlayerStatus status) {}

  @override
  Future<void> end() async {}
}
