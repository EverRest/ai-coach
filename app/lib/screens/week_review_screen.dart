import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:flutter/material.dart';
import 'package:player_engine/player_engine.dart';

import '../db.dart';
import '../l10n/app_localizations.dart';
import '../services.dart';

/// The advance criteria at the end of a week (FR-008).
class WeekReviewScreen extends StatefulWidget {
  const WeekReviewScreen(this.services, this.program, this.enrollment, {super.key});

  final AppServices services;
  final Program program;
  final Enrollment enrollment;

  @override
  State<WeekReviewScreen> createState() => _WeekReviewScreenState();
}

class _WeekReviewScreenState extends State<WeekReviewScreen> {
  final _checked = <int>{};

  Future<void> _finish({required bool repeat}) async {
    final e = widget.enrollment;
    final next = reviewWeek(e.week, widget.program.weeks.length, repeat: repeat);
    final criteria = jsonDecode(e.criteria) as Map<String, dynamic>;
    criteria['${e.week}'] = _checked.toList()..sort();
    await widget.services.db.saveEnrollment(
      e.copyWith(
        week: next.week,
        done: next.completed ? e.done : '[]',
        criteria: jsonEncode(criteria),
        completedAt: Value(next.completed ? DateTime.now().toUtc() : null),
      ),
    );
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final e = widget.enrollment;
    final week = widget.program.weeks[e.week];
    final passed = _checked.length == week.criteria.length;
    final last = e.week == widget.program.weeks.length - 1;
    final advance = last ? l.finishProgram : l.startWeek(e.week + 2);
    return Scaffold(
      appBar: AppBar(title: Text(l.reviewWeek)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(week.focus, style: Theme.of(context).textTheme.titleMedium),
          if (week.criteria.isNotEmpty) ...[const SizedBox(height: 16), Text(l.criteriaTitle)],
          for (final (i, c) in week.criteria.indexed)
            CheckboxListTile(
              title: Text(c),
              value: _checked.contains(i),
              onChanged: (v) => setState(() => v! ? _checked.add(i) : _checked.remove(i)),
            ),
          const SizedBox(height: 16),
          if (passed)
            FilledButton(onPressed: () => _finish(repeat: false), child: Text(advance))
          else ...[
            FilledButton(onPressed: () => _finish(repeat: true), child: Text(l.repeatWeek)),
            TextButton(onPressed: () => _finish(repeat: false), child: Text(l.continueAnyway)),
          ],
        ],
      ),
    );
  }
}
