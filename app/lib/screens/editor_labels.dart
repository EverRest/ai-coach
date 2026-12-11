/// Localized names for the schema values that the editor shows (constitution IX).
library;

import 'package:player_engine/player_engine.dart';

import '../l10n/app_localizations.dart';

String kindName(AppLocalizations l, SegmentKind k) => switch (k) {
  SegmentKind.prep => l.kindPrep,
  SegmentKind.work => l.kindWork,
  SegmentKind.rest => l.kindRest,
};

String cueModeName(AppLocalizations l, CueMode m) => switch (m) {
  CueMode.voice => l.cuesVoice,
  CueMode.beeps => l.cuesBeeps,
  CueMode.silent => l.cuesSilent,
};

/// A vocabulary category; an unknown one shows as it is.
String tokenCategoryName(AppLocalizations l, String category) => switch (category) {
  'stance' => l.categoryStance,
  'punches' => l.categoryPunches,
  'defense' => l.categoryDefense,
  'footwork' => l.categoryFootwork,
  'pivots_shifts' => l.categoryPivotsShifts,
  'feints' => l.categoryFeints,
  'rhythm' => l.categoryRhythm,
  _ => category,
};
