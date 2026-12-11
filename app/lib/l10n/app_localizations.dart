import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// No description provided for @appTitle.
  ///
  /// In en, this message translates to:
  /// **'AI Coach'**
  String get appTitle;

  /// No description provided for @quickTimer.
  ///
  /// In en, this message translates to:
  /// **'Quick timer'**
  String get quickTimer;

  /// No description provided for @workouts.
  ///
  /// In en, this message translates to:
  /// **'Workouts'**
  String get workouts;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get start;

  /// No description provided for @rounds.
  ///
  /// In en, this message translates to:
  /// **'Rounds'**
  String get rounds;

  /// No description provided for @workTime.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get workTime;

  /// No description provided for @restTime.
  ///
  /// In en, this message translates to:
  /// **'Rest'**
  String get restTime;

  /// No description provided for @prepTime.
  ///
  /// In en, this message translates to:
  /// **'Get ready'**
  String get prepTime;

  /// No description provided for @warningTime.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get warningTime;

  /// No description provided for @presetTabata.
  ///
  /// In en, this message translates to:
  /// **'Tabata'**
  String get presetTabata;

  /// No description provided for @phaseWork.
  ///
  /// In en, this message translates to:
  /// **'WORK'**
  String get phaseWork;

  /// No description provided for @phaseRest.
  ///
  /// In en, this message translates to:
  /// **'REST'**
  String get phaseRest;

  /// No description provided for @phasePrep.
  ///
  /// In en, this message translates to:
  /// **'GET READY'**
  String get phasePrep;

  /// No description provided for @phaseDone.
  ///
  /// In en, this message translates to:
  /// **'DONE'**
  String get phaseDone;

  /// No description provided for @repCounter.
  ///
  /// In en, this message translates to:
  /// **'{rep} / {count}'**
  String repCounter(int rep, int count);

  /// No description provided for @nextUp.
  ///
  /// In en, this message translates to:
  /// **'Next: {what}'**
  String nextUp(String what);

  /// No description provided for @pause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get pause;

  /// No description provided for @resume.
  ///
  /// In en, this message translates to:
  /// **'Resume'**
  String get resume;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @restartSegment.
  ///
  /// In en, this message translates to:
  /// **'Restart segment'**
  String get restartSegment;

  /// No description provided for @stop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stop;

  /// No description provided for @stopTitle.
  ///
  /// In en, this message translates to:
  /// **'Stop the workout?'**
  String get stopTitle;

  /// No description provided for @keepTraining.
  ///
  /// In en, this message translates to:
  /// **'Keep training'**
  String get keepTraining;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @overview.
  ///
  /// In en, this message translates to:
  /// **'Overview'**
  String get overview;

  /// No description provided for @totalTime.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get totalTime;

  /// No description provided for @timeLeft.
  ///
  /// In en, this message translates to:
  /// **'Left'**
  String get timeLeft;

  /// No description provided for @equipShadow.
  ///
  /// In en, this message translates to:
  /// **'Shadowboxing'**
  String get equipShadow;

  /// No description provided for @equipBag.
  ///
  /// In en, this message translates to:
  /// **'Heavy bag'**
  String get equipBag;

  /// No description provided for @equipPads.
  ///
  /// In en, this message translates to:
  /// **'Pads'**
  String get equipPads;

  /// No description provided for @equipRope.
  ///
  /// In en, this message translates to:
  /// **'Jump rope'**
  String get equipRope;

  /// No description provided for @equipNone.
  ///
  /// In en, this message translates to:
  /// **'No equipment'**
  String get equipNone;

  /// No description provided for @partnerNeeded.
  ///
  /// In en, this message translates to:
  /// **'Partner needed'**
  String get partnerNeeded;

  /// No description provided for @levelBeginner.
  ///
  /// In en, this message translates to:
  /// **'Beginner'**
  String get levelBeginner;

  /// No description provided for @levelIntermediate.
  ///
  /// In en, this message translates to:
  /// **'Intermediate'**
  String get levelIntermediate;

  /// No description provided for @levelAdvanced.
  ///
  /// In en, this message translates to:
  /// **'Advanced'**
  String get levelAdvanced;

  /// No description provided for @invalidWorkout.
  ///
  /// In en, this message translates to:
  /// **'This workout is not valid: {problem}'**
  String invalidWorkout(String problem);

  /// No description provided for @tips.
  ///
  /// In en, this message translates to:
  /// **'Tips'**
  String get tips;

  /// No description provided for @blocks.
  ///
  /// In en, this message translates to:
  /// **'Blocks'**
  String get blocks;

  /// No description provided for @summary.
  ///
  /// In en, this message translates to:
  /// **'Summary'**
  String get summary;

  /// No description provided for @sessionTime.
  ///
  /// In en, this message translates to:
  /// **'Time'**
  String get sessionTime;

  /// No description provided for @roundsOf.
  ///
  /// In en, this message translates to:
  /// **'{done} of {total}'**
  String roundsOf(int done, int total);

  /// No description provided for @skippedCount.
  ///
  /// In en, this message translates to:
  /// **'Skipped'**
  String get skippedCount;

  /// No description provided for @effort.
  ///
  /// In en, this message translates to:
  /// **'Effort'**
  String get effort;

  /// No description provided for @notSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get notSet;

  /// No description provided for @note.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get note;

  /// No description provided for @selfRating.
  ///
  /// In en, this message translates to:
  /// **'Self-rating'**
  String get selfRating;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @noSessions.
  ///
  /// In en, this message translates to:
  /// **'No sessions yet.'**
  String get noSessions;

  /// No description provided for @resumeTitle.
  ///
  /// In en, this message translates to:
  /// **'Resume the workout?'**
  String get resumeTitle;

  /// No description provided for @resumeBody.
  ///
  /// In en, this message translates to:
  /// **'{title} was interrupted. It continues at the start of the segment.'**
  String resumeBody(String title);

  /// No description provided for @discard.
  ///
  /// In en, this message translates to:
  /// **'Discard'**
  String get discard;

  /// No description provided for @holdToUnlock.
  ///
  /// In en, this message translates to:
  /// **'Hold to unlock'**
  String get holdToUnlock;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @stance.
  ///
  /// In en, this message translates to:
  /// **'Stance'**
  String get stance;

  /// No description provided for @orthodox.
  ///
  /// In en, this message translates to:
  /// **'Orthodox'**
  String get orthodox;

  /// No description provided for @southpaw.
  ///
  /// In en, this message translates to:
  /// **'Southpaw'**
  String get southpaw;

  /// No description provided for @voiceCues.
  ///
  /// In en, this message translates to:
  /// **'Voice cues'**
  String get voiceCues;

  /// No description provided for @keepScreenOn.
  ///
  /// In en, this message translates to:
  /// **'Keep the screen on'**
  String get keepScreenOn;

  /// No description provided for @library.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get library;

  /// No description provided for @categoryStance.
  ///
  /// In en, this message translates to:
  /// **'Stance and guard'**
  String get categoryStance;

  /// No description provided for @categoryPunches.
  ///
  /// In en, this message translates to:
  /// **'Punches'**
  String get categoryPunches;

  /// No description provided for @categoryDefense.
  ///
  /// In en, this message translates to:
  /// **'Defense'**
  String get categoryDefense;

  /// No description provided for @categoryFootwork.
  ///
  /// In en, this message translates to:
  /// **'Footwork'**
  String get categoryFootwork;

  /// No description provided for @categoryPivotsShifts.
  ///
  /// In en, this message translates to:
  /// **'Pivots and shifts'**
  String get categoryPivotsShifts;

  /// No description provided for @categoryFeints.
  ///
  /// In en, this message translates to:
  /// **'Feints'**
  String get categoryFeints;

  /// No description provided for @categoryCombinations.
  ///
  /// In en, this message translates to:
  /// **'Combinations'**
  String get categoryCombinations;

  /// No description provided for @sectionSteps.
  ///
  /// In en, this message translates to:
  /// **'Steps'**
  String get sectionSteps;

  /// No description provided for @sectionFeel.
  ///
  /// In en, this message translates to:
  /// **'What you feel'**
  String get sectionFeel;

  /// No description provided for @sectionMistakes.
  ///
  /// In en, this message translates to:
  /// **'Common mistakes'**
  String get sectionMistakes;

  /// No description provided for @sectionNuances.
  ///
  /// In en, this message translates to:
  /// **'Nuances'**
  String get sectionNuances;

  /// No description provided for @sectionSelfCheck.
  ///
  /// In en, this message translates to:
  /// **'Self-check'**
  String get sectionSelfCheck;

  /// No description provided for @sectionSafety.
  ///
  /// In en, this message translates to:
  /// **'Safety'**
  String get sectionSafety;

  /// No description provided for @sectionVariants.
  ///
  /// In en, this message translates to:
  /// **'Variants'**
  String get sectionVariants;

  /// No description provided for @sectionRelated.
  ///
  /// In en, this message translates to:
  /// **'Related combinations'**
  String get sectionRelated;

  /// No description provided for @sectionTokens.
  ///
  /// In en, this message translates to:
  /// **'Moves'**
  String get sectionTokens;

  /// No description provided for @slowMotion.
  ///
  /// In en, this message translates to:
  /// **'Slow motion'**
  String get slowMotion;

  /// No description provided for @angleFront.
  ///
  /// In en, this message translates to:
  /// **'Front'**
  String get angleFront;

  /// No description provided for @angleSide.
  ///
  /// In en, this message translates to:
  /// **'Side'**
  String get angleSide;

  /// No description provided for @trainThis.
  ///
  /// In en, this message translates to:
  /// **'Train this'**
  String get trainThis;

  /// No description provided for @searchLibrary.
  ///
  /// In en, this message translates to:
  /// **'Search moves'**
  String get searchLibrary;

  /// No description provided for @noResults.
  ///
  /// In en, this message translates to:
  /// **'No moves found'**
  String get noResults;

  /// No description provided for @masteryLearning.
  ///
  /// In en, this message translates to:
  /// **'Learning'**
  String get masteryLearning;

  /// No description provided for @masteryStable.
  ///
  /// In en, this message translates to:
  /// **'Stable'**
  String get masteryStable;

  /// No description provided for @masteryMastered.
  ///
  /// In en, this message translates to:
  /// **'Mastered'**
  String get masteryMastered;

  /// No description provided for @masteryNone.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get masteryNone;

  /// No description provided for @masteryTitle.
  ///
  /// In en, this message translates to:
  /// **'Mastery'**
  String get masteryTitle;

  /// No description provided for @masteredCount.
  ///
  /// In en, this message translates to:
  /// **'{done} / {total} mastered'**
  String masteredCount(int done, int total);

  /// No description provided for @trainTitle.
  ///
  /// In en, this message translates to:
  /// **'Train'**
  String get trainTitle;

  /// No description provided for @trainRound1.
  ///
  /// In en, this message translates to:
  /// **'Round 1: slow'**
  String get trainRound1;

  /// No description provided for @trainRound2.
  ///
  /// In en, this message translates to:
  /// **'Round 2: combinations'**
  String get trainRound2;

  /// No description provided for @trainRound3.
  ///
  /// In en, this message translates to:
  /// **'Round 3: free'**
  String get trainRound3;

  /// No description provided for @chooseProgram.
  ///
  /// In en, this message translates to:
  /// **'Choose a program'**
  String get chooseProgram;

  /// No description provided for @weekOf.
  ///
  /// In en, this message translates to:
  /// **'Week {week} of {count}'**
  String weekOf(int week, int count);

  /// No description provided for @restDay.
  ///
  /// In en, this message translates to:
  /// **'Rest day'**
  String get restDay;

  /// No description provided for @doneToday.
  ///
  /// In en, this message translates to:
  /// **'Done today'**
  String get doneToday;

  /// No description provided for @weekDone.
  ///
  /// In en, this message translates to:
  /// **'Week complete'**
  String get weekDone;

  /// No description provided for @missedWorkout.
  ///
  /// In en, this message translates to:
  /// **'Missed: {title}'**
  String missedWorkout(String title);

  /// No description provided for @changeProgram.
  ///
  /// In en, this message translates to:
  /// **'Change program'**
  String get changeProgram;

  /// No description provided for @reviewWeek.
  ///
  /// In en, this message translates to:
  /// **'Review week'**
  String get reviewWeek;

  /// No description provided for @finishWeek.
  ///
  /// In en, this message translates to:
  /// **'Finish week'**
  String get finishWeek;

  /// No description provided for @repeatWeek.
  ///
  /// In en, this message translates to:
  /// **'Repeat week'**
  String get repeatWeek;

  /// No description provided for @continueAnyway.
  ///
  /// In en, this message translates to:
  /// **'Continue anyway'**
  String get continueAnyway;

  /// No description provided for @startWeek.
  ///
  /// In en, this message translates to:
  /// **'Start week {week}'**
  String startWeek(int week);

  /// No description provided for @finishProgram.
  ///
  /// In en, this message translates to:
  /// **'Finish program'**
  String get finishProgram;

  /// No description provided for @programComplete.
  ///
  /// In en, this message translates to:
  /// **'Program complete'**
  String get programComplete;

  /// No description provided for @criteriaTitle.
  ///
  /// In en, this message translates to:
  /// **'Can you do this now?'**
  String get criteriaTitle;

  /// No description provided for @catalog.
  ///
  /// In en, this message translates to:
  /// **'Catalog'**
  String get catalog;

  /// No description provided for @programs.
  ///
  /// In en, this message translates to:
  /// **'Programs'**
  String get programs;

  /// No description provided for @filterLevel.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get filterLevel;

  /// No description provided for @filterGoal.
  ///
  /// In en, this message translates to:
  /// **'Goal'**
  String get filterGoal;

  /// No description provided for @filterStyle.
  ///
  /// In en, this message translates to:
  /// **'Style'**
  String get filterStyle;

  /// No description provided for @filterEquipment.
  ///
  /// In en, this message translates to:
  /// **'Equipment'**
  String get filterEquipment;

  /// No description provided for @filterDuration.
  ///
  /// In en, this message translates to:
  /// **'Session'**
  String get filterDuration;

  /// No description provided for @filterSessions.
  ///
  /// In en, this message translates to:
  /// **'Per week'**
  String get filterSessions;

  /// No description provided for @filterAny.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get filterAny;

  /// No description provided for @upToMinutes.
  ///
  /// In en, this message translates to:
  /// **'up to {minutes} min'**
  String upToMinutes(int minutes);

  /// No description provided for @perWeek.
  ///
  /// In en, this message translates to:
  /// **'{count} per week'**
  String perWeek(int count);

  /// No description provided for @setCurrent.
  ///
  /// In en, this message translates to:
  /// **'Set as current'**
  String get setCurrent;

  /// No description provided for @currentProgram.
  ///
  /// In en, this message translates to:
  /// **'Current program'**
  String get currentProgram;

  /// No description provided for @weekTitle.
  ///
  /// In en, this message translates to:
  /// **'Week {week}'**
  String weekTitle(int week);

  /// No description provided for @noPrograms.
  ///
  /// In en, this message translates to:
  /// **'No programs match these filters'**
  String get noPrograms;

  /// No description provided for @setupTitle.
  ///
  /// In en, this message translates to:
  /// **'Set up your training'**
  String get setupTitle;

  /// No description provided for @setupEquipment.
  ///
  /// In en, this message translates to:
  /// **'What do you have?'**
  String get setupEquipment;

  /// No description provided for @setupSessions.
  ///
  /// In en, this message translates to:
  /// **'Sessions per week'**
  String get setupSessions;

  /// No description provided for @setupStyle.
  ///
  /// In en, this message translates to:
  /// **'Style'**
  String get setupStyle;

  /// No description provided for @showPrograms.
  ///
  /// In en, this message translates to:
  /// **'Show programs'**
  String get showPrograms;

  /// No description provided for @suggested.
  ///
  /// In en, this message translates to:
  /// **'Suggested for you'**
  String get suggested;

  /// No description provided for @trainingSetup.
  ///
  /// In en, this message translates to:
  /// **'Training setup'**
  String get trainingSetup;

  /// No description provided for @editWorkout.
  ///
  /// In en, this message translates to:
  /// **'Edit workout'**
  String get editWorkout;

  /// No description provided for @newWorkout.
  ///
  /// In en, this message translates to:
  /// **'New workout'**
  String get newWorkout;

  /// No description provided for @copyAndEdit.
  ///
  /// In en, this message translates to:
  /// **'Copy and edit'**
  String get copyAndEdit;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @myWorkouts.
  ///
  /// In en, this message translates to:
  /// **'My workouts'**
  String get myWorkouts;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @duplicate.
  ///
  /// In en, this message translates to:
  /// **'Duplicate'**
  String get duplicate;

  /// No description provided for @moveUp.
  ///
  /// In en, this message translates to:
  /// **'Move up'**
  String get moveUp;

  /// No description provided for @moveDown.
  ///
  /// In en, this message translates to:
  /// **'Move down'**
  String get moveDown;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @addBlock.
  ///
  /// In en, this message translates to:
  /// **'Add block'**
  String get addBlock;

  /// No description provided for @addSegment.
  ///
  /// In en, this message translates to:
  /// **'Add segment'**
  String get addSegment;

  /// No description provided for @editSegment.
  ///
  /// In en, this message translates to:
  /// **'Edit segment'**
  String get editSegment;

  /// No description provided for @fieldTitle.
  ///
  /// In en, this message translates to:
  /// **'Title'**
  String get fieldTitle;

  /// No description provided for @fieldRepeat.
  ///
  /// In en, this message translates to:
  /// **'Repeat'**
  String get fieldRepeat;

  /// No description provided for @fieldRestBetween.
  ///
  /// In en, this message translates to:
  /// **'Rest between, s'**
  String get fieldRestBetween;

  /// No description provided for @fieldKind.
  ///
  /// In en, this message translates to:
  /// **'Kind'**
  String get fieldKind;

  /// No description provided for @fieldDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration, s'**
  String get fieldDuration;

  /// No description provided for @fieldEquipment.
  ///
  /// In en, this message translates to:
  /// **'Equipment'**
  String get fieldEquipment;

  /// No description provided for @fieldCues.
  ///
  /// In en, this message translates to:
  /// **'Cues'**
  String get fieldCues;

  /// No description provided for @fieldEveryMin.
  ///
  /// In en, this message translates to:
  /// **'Call every, min s'**
  String get fieldEveryMin;

  /// No description provided for @fieldEveryMax.
  ///
  /// In en, this message translates to:
  /// **'Call every, max s'**
  String get fieldEveryMax;

  /// No description provided for @fieldNote.
  ///
  /// In en, this message translates to:
  /// **'Note'**
  String get fieldNote;

  /// No description provided for @fieldWarning.
  ///
  /// In en, this message translates to:
  /// **'Warning, s'**
  String get fieldWarning;

  /// No description provided for @fieldPartner.
  ///
  /// In en, this message translates to:
  /// **'Partner needed'**
  String get fieldPartner;

  /// No description provided for @fieldIntensityMin.
  ///
  /// In en, this message translates to:
  /// **'Intensity, min'**
  String get fieldIntensityMin;

  /// No description provided for @fieldIntensityMax.
  ///
  /// In en, this message translates to:
  /// **'Intensity, max'**
  String get fieldIntensityMax;

  /// No description provided for @drillPunches.
  ///
  /// In en, this message translates to:
  /// **'Punches'**
  String get drillPunches;

  /// No description provided for @drillCombos.
  ///
  /// In en, this message translates to:
  /// **'Combinations'**
  String get drillCombos;

  /// No description provided for @drillExercise.
  ///
  /// In en, this message translates to:
  /// **'Exercise'**
  String get drillExercise;

  /// No description provided for @cueScript.
  ///
  /// In en, this message translates to:
  /// **'Timed calls'**
  String get cueScript;

  /// No description provided for @fieldAt.
  ///
  /// In en, this message translates to:
  /// **'At, s'**
  String get fieldAt;

  /// No description provided for @fieldSay.
  ///
  /// In en, this message translates to:
  /// **'Say'**
  String get fieldSay;

  /// No description provided for @addCall.
  ///
  /// In en, this message translates to:
  /// **'Add call'**
  String get addCall;

  /// No description provided for @poolCombos.
  ///
  /// In en, this message translates to:
  /// **'Random combinations'**
  String get poolCombos;

  /// No description provided for @poolDirections.
  ///
  /// In en, this message translates to:
  /// **'Random directions'**
  String get poolDirections;

  /// No description provided for @poolRhythm.
  ///
  /// In en, this message translates to:
  /// **'Random rhythm'**
  String get poolRhythm;

  /// No description provided for @addPunch.
  ///
  /// In en, this message translates to:
  /// **'Add punch'**
  String get addPunch;

  /// No description provided for @addCombination.
  ///
  /// In en, this message translates to:
  /// **'Add combination'**
  String get addCombination;

  /// No description provided for @addExercise.
  ///
  /// In en, this message translates to:
  /// **'Set exercise'**
  String get addExercise;

  /// No description provided for @addDirection.
  ///
  /// In en, this message translates to:
  /// **'Add direction'**
  String get addDirection;

  /// No description provided for @addRhythm.
  ///
  /// In en, this message translates to:
  /// **'Add rhythm'**
  String get addRhythm;

  /// No description provided for @pickMoves.
  ///
  /// In en, this message translates to:
  /// **'Pick moves'**
  String get pickMoves;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @totalDuration.
  ///
  /// In en, this message translates to:
  /// **'Total time {time}'**
  String totalDuration(String time);

  /// No description provided for @kindPrep.
  ///
  /// In en, this message translates to:
  /// **'Get ready'**
  String get kindPrep;

  /// No description provided for @kindWork.
  ///
  /// In en, this message translates to:
  /// **'Work'**
  String get kindWork;

  /// No description provided for @kindRest.
  ///
  /// In en, this message translates to:
  /// **'Rest'**
  String get kindRest;

  /// No description provided for @cuesVoice.
  ///
  /// In en, this message translates to:
  /// **'Voice'**
  String get cuesVoice;

  /// No description provided for @cuesBeeps.
  ///
  /// In en, this message translates to:
  /// **'Beeps'**
  String get cuesBeeps;

  /// No description provided for @cuesSilent.
  ///
  /// In en, this message translates to:
  /// **'Silent'**
  String get cuesSilent;

  /// No description provided for @categoryRhythm.
  ///
  /// In en, this message translates to:
  /// **'Rhythm'**
  String get categoryRhythm;

  /// No description provided for @importTitle.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get importTitle;

  /// No description provided for @importHint.
  ///
  /// In en, this message translates to:
  /// **'Paste a workout description'**
  String get importHint;

  /// No description provided for @choosePhoto.
  ///
  /// In en, this message translates to:
  /// **'Choose photo'**
  String get choosePhoto;

  /// No description provided for @removePhoto.
  ///
  /// In en, this message translates to:
  /// **'Remove photo'**
  String get removePhoto;

  /// No description provided for @convert.
  ///
  /// In en, this message translates to:
  /// **'Convert'**
  String get convert;

  /// No description provided for @converting.
  ///
  /// In en, this message translates to:
  /// **'Converting. This can take a minute.'**
  String get converting;

  /// No description provided for @importReview.
  ///
  /// In en, this message translates to:
  /// **'Check the drafts'**
  String get importReview;

  /// No description provided for @saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get saved;

  /// No description provided for @discardDrafts.
  ///
  /// In en, this message translates to:
  /// **'Discard the drafts that are not saved?'**
  String get discardDrafts;

  /// No description provided for @keepEditing.
  ///
  /// In en, this message translates to:
  /// **'Stay'**
  String get keepEditing;

  /// No description provided for @serverSettings.
  ///
  /// In en, this message translates to:
  /// **'Import server'**
  String get serverSettings;

  /// No description provided for @serverUrl.
  ///
  /// In en, this message translates to:
  /// **'Server address'**
  String get serverUrl;

  /// No description provided for @serverToken.
  ///
  /// In en, this message translates to:
  /// **'Token'**
  String get serverToken;

  /// No description provided for @setUpServer.
  ///
  /// In en, this message translates to:
  /// **'Set up the server'**
  String get setUpServer;

  /// No description provided for @errBadUrl.
  ///
  /// In en, this message translates to:
  /// **'Set an https:// server address.'**
  String get errBadUrl;

  /// No description provided for @errNetwork.
  ///
  /// In en, this message translates to:
  /// **'The server cannot be reached.'**
  String get errNetwork;

  /// No description provided for @errUnauthorized.
  ///
  /// In en, this message translates to:
  /// **'The server refused the token.'**
  String get errUnauthorized;

  /// No description provided for @errNoWorkout.
  ///
  /// In en, this message translates to:
  /// **'No workout found.'**
  String get errNoWorkout;

  /// No description provided for @errUnreadable.
  ///
  /// In en, this message translates to:
  /// **'The photo cannot be read.'**
  String get errUnreadable;

  /// No description provided for @errInvalidResult.
  ///
  /// In en, this message translates to:
  /// **'The result was not valid. Try again.'**
  String get errInvalidResult;

  /// No description provided for @errDailyLimit.
  ///
  /// In en, this message translates to:
  /// **'The daily limit is used up. Try again tomorrow.'**
  String get errDailyLimit;

  /// No description provided for @errAiUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The AI service did not answer.'**
  String get errAiUnavailable;

  /// No description provided for @errTooLarge.
  ///
  /// In en, this message translates to:
  /// **'The photo is too large.'**
  String get errTooLarge;

  /// No description provided for @errBadInput.
  ///
  /// In en, this message translates to:
  /// **'Enter 20 000 characters or less, or choose a photo.'**
  String get errBadInput;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
