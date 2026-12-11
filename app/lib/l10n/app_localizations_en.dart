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

  @override
  String get settings => 'Settings';

  @override
  String get stance => 'Stance';

  @override
  String get orthodox => 'Orthodox';

  @override
  String get southpaw => 'Southpaw';

  @override
  String get voiceCues => 'Voice cues';

  @override
  String get keepScreenOn => 'Keep the screen on';

  @override
  String get library => 'Library';

  @override
  String get categoryStance => 'Stance and guard';

  @override
  String get categoryPunches => 'Punches';

  @override
  String get categoryDefense => 'Defense';

  @override
  String get categoryFootwork => 'Footwork';

  @override
  String get categoryPivotsShifts => 'Pivots and shifts';

  @override
  String get categoryFeints => 'Feints';

  @override
  String get categoryCombinations => 'Combinations';

  @override
  String get sectionSteps => 'Steps';

  @override
  String get sectionFeel => 'What you feel';

  @override
  String get sectionMistakes => 'Common mistakes';

  @override
  String get sectionNuances => 'Nuances';

  @override
  String get sectionSelfCheck => 'Self-check';

  @override
  String get sectionSafety => 'Safety';

  @override
  String get sectionVariants => 'Variants';

  @override
  String get sectionRelated => 'Related combinations';

  @override
  String get sectionTokens => 'Moves';

  @override
  String get slowMotion => 'Slow motion';

  @override
  String get angleFront => 'Front';

  @override
  String get angleSide => 'Side';

  @override
  String get trainThis => 'Train this';

  @override
  String get searchLibrary => 'Search moves';

  @override
  String get noResults => 'No moves found';

  @override
  String get masteryLearning => 'Learning';

  @override
  String get masteryStable => 'Stable';

  @override
  String get masteryMastered => 'Mastered';

  @override
  String get masteryNone => 'Not set';

  @override
  String get masteryTitle => 'Mastery';

  @override
  String masteredCount(int done, int total) {
    return '$done / $total mastered';
  }

  @override
  String get trainTitle => 'Train';

  @override
  String get trainRound1 => 'Round 1: slow';

  @override
  String get trainRound2 => 'Round 2: combinations';

  @override
  String get trainRound3 => 'Round 3: free';

  @override
  String get chooseProgram => 'Choose a program';

  @override
  String weekOf(int week, int count) {
    return 'Week $week of $count';
  }

  @override
  String get restDay => 'Rest day';

  @override
  String get doneToday => 'Done today';

  @override
  String get weekDone => 'Week complete';

  @override
  String missedWorkout(String title) {
    return 'Missed: $title';
  }

  @override
  String get changeProgram => 'Change program';

  @override
  String get reviewWeek => 'Review week';

  @override
  String get finishWeek => 'Finish week';

  @override
  String get repeatWeek => 'Repeat week';

  @override
  String get continueAnyway => 'Continue anyway';

  @override
  String startWeek(int week) {
    return 'Start week $week';
  }

  @override
  String get finishProgram => 'Finish program';

  @override
  String get programComplete => 'Program complete';

  @override
  String get criteriaTitle => 'Can you do this now?';

  @override
  String get catalog => 'Catalog';

  @override
  String get programs => 'Programs';

  @override
  String get filterLevel => 'Level';

  @override
  String get filterGoal => 'Goal';

  @override
  String get filterStyle => 'Style';

  @override
  String get filterEquipment => 'Equipment';

  @override
  String get filterDuration => 'Session';

  @override
  String get filterSessions => 'Per week';

  @override
  String get filterAny => 'Any';

  @override
  String upToMinutes(int minutes) {
    return 'up to $minutes min';
  }

  @override
  String perWeek(int count) {
    return '$count per week';
  }

  @override
  String get setCurrent => 'Set as current';

  @override
  String get currentProgram => 'Current program';

  @override
  String weekTitle(int week) {
    return 'Week $week';
  }

  @override
  String get noPrograms => 'No programs match these filters';

  @override
  String get setupTitle => 'Set up your training';

  @override
  String get setupEquipment => 'What do you have?';

  @override
  String get setupSessions => 'Sessions per week';

  @override
  String get setupStyle => 'Style';

  @override
  String get showPrograms => 'Show programs';

  @override
  String get suggested => 'Suggested for you';

  @override
  String get trainingSetup => 'Training setup';

  @override
  String get editWorkout => 'Edit workout';

  @override
  String get newWorkout => 'New workout';

  @override
  String get copyAndEdit => 'Copy and edit';

  @override
  String get edit => 'Edit';

  @override
  String get myWorkouts => 'My workouts';

  @override
  String get delete => 'Delete';

  @override
  String get duplicate => 'Duplicate';

  @override
  String get moveUp => 'Move up';

  @override
  String get moveDown => 'Move down';

  @override
  String get done => 'Done';

  @override
  String get addBlock => 'Add block';

  @override
  String get addSegment => 'Add segment';

  @override
  String get editSegment => 'Edit segment';

  @override
  String get fieldTitle => 'Title';

  @override
  String get fieldRepeat => 'Repeat';

  @override
  String get fieldRestBetween => 'Rest between, s';

  @override
  String get fieldKind => 'Kind';

  @override
  String get fieldDuration => 'Duration, s';

  @override
  String get fieldEquipment => 'Equipment';

  @override
  String get fieldCues => 'Cues';

  @override
  String get fieldEveryMin => 'Call every, min s';

  @override
  String get fieldEveryMax => 'Call every, max s';

  @override
  String get fieldNote => 'Note';

  @override
  String get fieldWarning => 'Warning, s';

  @override
  String get fieldPartner => 'Partner needed';

  @override
  String get fieldIntensityMin => 'Intensity, min';

  @override
  String get fieldIntensityMax => 'Intensity, max';

  @override
  String get drillPunches => 'Punches';

  @override
  String get drillCombos => 'Combinations';

  @override
  String get drillExercise => 'Exercise';

  @override
  String get cueScript => 'Timed calls';

  @override
  String get fieldAt => 'At, s';

  @override
  String get fieldSay => 'Say';

  @override
  String get addCall => 'Add call';

  @override
  String get poolCombos => 'Random combinations';

  @override
  String get poolDirections => 'Random directions';

  @override
  String get poolRhythm => 'Random rhythm';

  @override
  String get addPunch => 'Add punch';

  @override
  String get addCombination => 'Add combination';

  @override
  String get addExercise => 'Set exercise';

  @override
  String get addDirection => 'Add direction';

  @override
  String get addRhythm => 'Add rhythm';

  @override
  String get pickMoves => 'Pick moves';

  @override
  String get clear => 'Clear';

  @override
  String totalDuration(String time) {
    return 'Total time $time';
  }

  @override
  String get kindPrep => 'Get ready';

  @override
  String get kindWork => 'Work';

  @override
  String get kindRest => 'Rest';

  @override
  String get cuesVoice => 'Voice';

  @override
  String get cuesBeeps => 'Beeps';

  @override
  String get cuesSilent => 'Silent';

  @override
  String get categoryRhythm => 'Rhythm';

  @override
  String get importTitle => 'Import';

  @override
  String get importHint => 'Paste a workout description';

  @override
  String get choosePhoto => 'Choose photo';

  @override
  String get removePhoto => 'Remove photo';

  @override
  String get convert => 'Convert';

  @override
  String get converting => 'Converting. This can take a minute.';

  @override
  String get importReview => 'Check the drafts';

  @override
  String get saved => 'Saved';

  @override
  String get discardDrafts => 'Discard the drafts that are not saved?';

  @override
  String get keepEditing => 'Stay';

  @override
  String get serverSettings => 'Import server';

  @override
  String get serverUrl => 'Server address';

  @override
  String get serverToken => 'Token';

  @override
  String get setUpServer => 'Set up the server';

  @override
  String get errBadUrl => 'Set an https:// server address.';

  @override
  String get errNetwork => 'The server cannot be reached.';

  @override
  String get errUnauthorized => 'The server refused the token.';

  @override
  String get errNoWorkout => 'No workout found.';

  @override
  String get errUnreadable => 'The photo cannot be read.';

  @override
  String get errInvalidResult => 'The result was not valid. Try again.';

  @override
  String get errDailyLimit => 'The daily limit is used up. Try again tomorrow.';

  @override
  String get errAiUnavailable => 'The AI service did not answer.';

  @override
  String get errTooLarge => 'The photo is too large.';

  @override
  String get errBadInput =>
      'Enter 20 000 characters or less, or choose a photo.';
}
