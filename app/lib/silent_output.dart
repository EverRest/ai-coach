/// Placeholder output until the real audio layer passes the device spike (tasks T011-T012, T024-T025).
/// It plays nothing. It lets the screens run.
library;

import 'package:flutter/foundation.dart';

import 'player_output.dart';

class SilentOutput implements PlayerOutput {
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
