/// Program suggestion after the first-run setup (research R7).
library;

import 'catalog.dart';
import 'program.dart';
import 'workout.dart';

class Profile {
  const Profile({required this.level, required this.equipment, required this.sessionsPerWeek, this.style});

  final Level level;

  /// What the user has. Shadow boxing needs nothing.
  final Set<Equipment> equipment;
  final int sessionsPerWeek;
  final String? style;
}

const _free = {Equipment.shadow, Equipment.none};

/// Up to 3 programs, best first. Harder programs are left out.
List<Program> suggestPrograms(List<Program> programs, Profile profile) {
  List<int> score(Program p) => [
        p.equipment.where((e) => !_free.contains(e) && !profile.equipment.contains(e)).length,
        (sessionsPerWeek(p) - profile.sessionsPerWeek).abs(),
        profile.style == null || p.styleTags.contains(profile.style) ? 0 : 1,
        profile.level.index - p.level.index,
      ];
  int compare(Program a, Program b) {
    final x = score(a), y = score(b);
    for (var i = 0; i < x.length; i++) {
      if (x[i] != y[i]) return x[i] - y[i];
    }
    return a.id.compareTo(b.id);
  }

  final fit = [for (final p in programs) if (p.level.index <= profile.level.index) p]..sort(compare);
  return fit.take(3).toList();
}
