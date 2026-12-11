/// Catalog filters (FR-006). A null value does not filter.
library;

import 'program.dart';
import 'timeline.dart';
import 'workout.dart';

class CatalogFilter {
  const CatalogFilter({this.level, this.goal, this.style, this.equipment, this.maxMinutes, this.sessionsPerWeek});

  final Level? level;
  final String? goal;
  final String? style;
  final Equipment? equipment;
  final int? maxMinutes;
  final int? sessionsPerWeek;
}

/// Workout days in the first week.
int sessionsPerWeek(Program p) => p.weeks.first.days.nonNulls.length;

bool _fits(Workout w, int? maxMinutes) => maxMinutes == null || expand(w).totalMs <= maxMinutes * 60000;

/// The duration filter applies to the longest session of the program.
List<Program> filterPrograms(List<Program> programs, CatalogFilter f) => [
      for (final p in programs)
        if ((f.level == null || p.level == f.level) &&
            (f.goal == null || p.goal == f.goal) &&
            (f.style == null || p.styleTags.contains(f.style)) &&
            (f.equipment == null || p.equipment.contains(f.equipment)) &&
            (f.sessionsPerWeek == null || sessionsPerWeek(p) == f.sessionsPerWeek) &&
            p.workouts.values.every((w) => _fits(w, f.maxMinutes)))
          p,
    ];

/// A single workout has no goal and no weekly schedule, so those filters hide it.
bool matchesWorkout(Workout w, CatalogFilter f) =>
    f.goal == null &&
    f.sessionsPerWeek == null &&
    (f.level == null || w.level == f.level) &&
    (f.style == null || w.styleTags.contains(f.style)) &&
    (f.equipment == null || w.equipment.contains(f.equipment)) &&
    _fits(w, f.maxMinutes);
