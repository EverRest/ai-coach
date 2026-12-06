/// What the screens share. Tests replace the clock and the output.
library;

import 'package:flutter/material.dart';
import 'package:player_engine/player_engine.dart';

import 'db.dart';
import 'player_controller.dart';
import 'player_output.dart';
import 'screens/player_screen.dart';
import 'screens/summary_screen.dart';
import 'session.dart';

class AppServices {
  AppServices({
    required this.db,
    required this.createOutput,
    Clock Function()? createClock,
    this.keepAwake = _ignore,
  }) : createClock = createClock ?? StopwatchClock.new;

  static void _ignore(bool _) {}

  final AppDb db;
  final PlayerOutput Function() createOutput;
  final Clock Function() createClock;

  /// Keeps the screen on while a workout runs. The app passes the real one.
  final void Function(bool on) keepAwake;

  /// Opens the player for [workout] with the stored stance and voice setting.
  /// With [resumeFrom] it continues a saved run.
  Future<void> run(BuildContext context, Workout workout, {RunState? resumeFrom}) async {
    final controller = PlayerController(
      workout: workout,
      clock: createClock(),
      output: createOutput(),
      stance: await db.stance(),
      voiceEnabled: await db.voiceEnabled(),
      store: db,
      resumeFrom: resumeFrom,
    );
    if (!context.mounted) return;
    final awake = await db.keepScreenOn();
    if (!context.mounted) return;
    if (awake) keepAwake(true);
    try {
      await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => PlayerScreen(controller: controller)));
    } finally {
      if (awake) keepAwake(false);
    }
    // The run is over. A short run is not kept and has no summary.
    final id = await db.saveSession(controller.sessionDraft());
    final session = id == null ? null : await db.session(id);
    if (session != null && context.mounted) {
      await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => SummaryScreen(this, session)));
    }
  }
}
