/// The quick timer is an ordinary workout (constitution II).
library;

import 'settings_types.dart';
import 'workout.dart';

const quickTimerPresets = <String, QuickTimer>{
  '3x3': (rounds: 3, workS: 180, restS: 60, prepS: 10, warningS: 10),
  '12x3': (rounds: 12, workS: 180, restS: 60, prepS: 10, warningS: 10),
  '10-10x18': (rounds: 18, workS: 10, restS: 10, prepS: 10, warningS: 0),
  'tabata': (rounds: 8, workS: 20, restS: 10, prepS: 10, warningS: 0),
};

/// The block titles show in the player. The app passes them in its language.
Workout quickTimerWorkout(QuickTimer t, {String prepTitle = 'Get ready', String roundsTitle = 'Rounds'}) => Workout(
      id: 'quick-timer',
      title: 'Quick timer',
      level: Level.beginner,
      blocks: [
        if (t.prepS > 0)
          Block(title: prepTitle, segments: [Segment(kind: SegmentKind.prep, durationS: t.prepS, warningS: 0)]),
        Block(
          title: roundsTitle,
          repeat: t.rounds,
          restBetweenS: t.restS > 0 ? t.restS : null,
          segments: [
            Segment(
              kind: SegmentKind.work,
              durationS: t.workS,
              warningS: t.warningS < t.workS ? t.warningS : 0,
            ),
          ],
        ),
      ],
    );
