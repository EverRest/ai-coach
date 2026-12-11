/// What the screens share. Tests replace the clock and the output.
library;

import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:movement_library/movement_library.dart';
import 'package:path_provider/path_provider.dart';
import 'package:player_engine/player_engine.dart';

import 'db.dart';
import 'import_client.dart';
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
    Library? library,
    this.programs = const [],
    this.askSetup = false,
    int Function()? weekday,
    this.convert = importWorkouts,
    this.pickPhoto = _pickFromGallery,
    this.photoDir = _documentsPhotos,
  }) : createClock = createClock ?? StopwatchClock.new,
       library = library ?? Library([]),
       weekday = weekday ?? _today;

  static void _ignore(bool _) {}

  /// The picker scales and compresses, so a photo stays far below the server limit.
  static Future<Uint8List?> _pickFromGallery() async {
    final file = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      maxWidth: 2000,
      maxHeight: 2000,
      imageQuality: 85,
    );
    return file?.readAsBytes();
  }

  static Future<Directory> _documentsPhotos() async =>
      Directory('${(await getApplicationDocumentsDirectory()).path}/import_photos');
  static int _today() => DateTime.now().weekday - 1;

  final AppDb db;

  /// Sends text or a photo to the import server.
  final Future<ImportResult> Function(String url, String token, Map<String, dynamic> body) convert;
  final Future<Uint8List?> Function() pickPhoto;
  final Future<Directory> Function() photoDir;

  /// Today as 0 (Monday) to 6.
  final int Function() weekday;

  /// Show the first-run setup until the user answers or skips it.
  final bool askSetup;

  /// The bundled programs.
  final List<Program> programs;

  /// The bundled movement library.
  final Library library;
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
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => PlayerScreen(controller: controller, onStanceChanged: db.setStance, services: this),
        ),
      );
    } finally {
      if (awake) keepAwake(false);
    }
    // The run is over. A short run is not kept and has no summary.
    final id = await finishRun(controller.sessionDraft());
    final session = id == null ? null : await db.session(id);
    if (session != null && context.mounted) {
      await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => SummaryScreen(this, session)));
    }
  }

  /// Saves the session. A kept session marks its day in the current program (FR-005).
  Future<String?> finishRun(SessionDraft draft) async {
    final id = await db.saveSession(draft);
    final e = id == null ? null : await db.currentEnrollment();
    final program = programs.where((p) => p.id == e?.programId).firstOrNull;
    if (e == null || program == null) return id;
    final done = markDone(program.weeks[e.week], doneDays(e), draft.workout.id);
    await db.saveEnrollment(e.copyWith(done: jsonEncode(done.toList())));
    return id;
  }
}
