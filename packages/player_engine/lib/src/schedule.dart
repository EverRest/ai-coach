/// Where the user is inside a program week (feature 003, research R3 and R4).
/// Day indexes are 0 (Monday) to 6.
library;

import 'program.dart';

/// Workout days before [weekday] that are not done.
List<int> missedDays(Week week, int weekday, Set<int> done) => [
      for (var d = 0; d < weekday; d++)
        if (week.days[d] != null && !done.contains(d)) d,
    ];

/// [done] plus the first open day that has [workoutId]. Unchanged if there is none.
Set<int> markDone(Week week, Set<int> done, String workoutId) {
  for (final (d, id) in week.days.indexed) {
    if (id == workoutId && !done.contains(d)) return {...done, d};
  }
  return done;
}

bool weekComplete(Week week, Set<int> done) =>
    week.days.indexed.every((e) => e.$2 == null || done.contains(e.$1));

/// The week after the review of [week] (0-based). The done days restart in every case but completion.
({int week, bool completed}) reviewWeek(int week, int weekCount, {required bool repeat}) {
  if (repeat) return (week: week, completed: false);
  final last = week >= weekCount - 1;
  return (week: last ? week : week + 1, completed: last);
}
