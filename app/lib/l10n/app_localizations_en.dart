// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'AI Coach';

  @override
  String get quickTimer => 'Quick timer';

  @override
  String get workouts => 'Workouts';

  @override
  String get start => 'Start';

  @override
  String get rounds => 'Rounds';

  @override
  String get workTime => 'Work';

  @override
  String get restTime => 'Rest';

  @override
  String get prepTime => 'Get ready';

  @override
  String get warningTime => 'Warning';

  @override
  String get presetTabata => 'Tabata';

  @override
  String get phaseWork => 'WORK';

  @override
  String get phaseRest => 'REST';

  @override
  String get phasePrep => 'GET READY';

  @override
  String get phaseDone => 'DONE';

  @override
  String repCounter(int rep, int count) {
    return '$rep / $count';
  }

  @override
  String nextUp(String what) {
    return 'Next: $what';
  }

  @override
  String get pause => 'Pause';

  @override
  String get resume => 'Resume';

  @override
  String get skip => 'Skip';

  @override
  String get restartSegment => 'Restart segment';

  @override
  String get stop => 'Stop';

  @override
  String get stopTitle => 'Stop the workout?';

  @override
  String get keepTraining => 'Keep training';

  @override
  String get close => 'Close';

  @override
  String get overview => 'Overview';

  @override
  String get totalTime => 'Total';

  @override
  String get timeLeft => 'Left';

  @override
  String get equipShadow => 'Shadowboxing';

  @override
  String get equipBag => 'Heavy bag';

  @override
  String get equipPads => 'Pads';

  @override
  String get equipRope => 'Jump rope';

  @override
  String get equipNone => 'No equipment';

  @override
  String get partnerNeeded => 'Partner needed';

  @override
  String get levelBeginner => 'Beginner';

  @override
  String get levelIntermediate => 'Intermediate';

  @override
  String get levelAdvanced => 'Advanced';

  @override
  String invalidWorkout(String problem) {
    return 'This workout is not valid: $problem';
  }

  @override
  String get tips => 'Tips';

  @override
  String get blocks => 'Blocks';

  @override
  String get summary => 'Summary';

  @override
  String get sessionTime => 'Time';

  @override
  String roundsOf(int done, int total) {
    return '$done of $total';
  }

  @override
  String get skippedCount => 'Skipped';

  @override
  String get effort => 'Effort';

  @override
  String get notSet => 'Not set';

  @override
  String get note => 'Note';

  @override
  String get selfRating => 'Self-rating';

  @override
  String get save => 'Save';

  @override
  String get history => 'History';

  @override
  String get noSessions => 'No sessions yet.';

  @override
  String get resumeTitle => 'Resume the workout?';

  @override
  String resumeBody(String title) {
    return '$title was interrupted. It continues at the start of the segment.';
  }

  @override
  String get discard => 'Discard';

  @override
  String get holdToUnlock => 'Hold to unlock';
}
