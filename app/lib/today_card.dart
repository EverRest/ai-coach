/// The current program on the home screen: week, focus and today's workout (FR-004).
library;

import 'package:flutter/material.dart';
import 'package:player_engine/player_engine.dart';

import 'db.dart';
import 'l10n/app_localizations.dart';
import 'services.dart';

class TodayCard extends StatelessWidget {
  const TodayCard(
    this.services,
    this.enrollment, {
    required this.onStart,
    required this.onChoose,
    required this.onReview,
    super.key,
  });

  final AppServices services;
  final Enrollment? enrollment;
  final ValueChanged<Workout> onStart;
  final VoidCallback onChoose;
  final void Function(Program, Enrollment) onReview;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final e = enrollment;
    final program = services.programs.where((p) => p.id == e?.programId).firstOrNull;
    if (e == null || program == null) {
      return OutlinedButton(
        onPressed: onChoose,
        child: Padding(padding: const EdgeInsets.all(16), child: Text(l.chooseProgram)),
      );
    }
    final text = Theme.of(context).textTheme;
    final week = program.weeks[e.week];
    final done = doneDays(e);
    final today = services.weekday();
    final id = week.days[today];
    final workout = id == null ? null : program.workouts[id]!;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(program.title, style: text.titleLarge),
            Text(l.weekOf(e.week + 1, program.weeks.length), style: text.titleSmall),
            Text(week.focus),
            const SizedBox(height: 12),
            if (e.completedAt != null)
              Text(l.programComplete, style: text.titleMedium)
            else ...[
              if (weekComplete(week, done)) ...[
                Text(l.weekDone, style: text.titleMedium),
                FilledButton(onPressed: () => onReview(program, e), child: Text(l.reviewWeek)),
              ] else ...[
                if (workout == null)
                  Text(l.restDay, style: text.titleMedium)
                else ...[
                  Text(workout.title, style: text.titleMedium),
                  if (done.contains(today))
                    Text(l.doneToday)
                  else
                    FilledButton(onPressed: () => onStart(workout), child: Text(l.start)),
                ],
                for (final d in missedDays(week, today, done))
                  TextButton(
                    onPressed: () => onStart(program.workouts[week.days[d]]!),
                    child: Text(l.missedWorkout(program.workouts[week.days[d]]!.title)),
                  ),
                TextButton(onPressed: () => onReview(program, e), child: Text(l.finishWeek)),
              ],
            ],
            TextButton(onPressed: onChoose, child: Text(l.changeProgram)),
          ],
        ),
      ),
    );
  }
}
