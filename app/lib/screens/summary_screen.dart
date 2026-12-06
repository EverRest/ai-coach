import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:player_engine/player_engine.dart';

import '../db.dart';
import '../format.dart';
import '../l10n/app_localizations.dart';
import '../services.dart';
import '../session.dart';

/// Shows a saved session and lets the user add effort, a note and ratings.
class SummaryScreen extends StatefulWidget {
  const SummaryScreen(this.services, this.session, {super.key});

  final AppServices services;
  final Session session;

  @override
  State<SummaryScreen> createState() => _SummaryScreenState();
}

class _SummaryScreenState extends State<SummaryScreen> {
  late final Workout _workout =
      Workout.fromJson(jsonDecode(widget.session.workoutJson) as Map<String, dynamic>);
  late int? _effort = widget.session.effort;
  late final _note = TextEditingController(text: widget.session.note);
  late final Map<String, int> _ratings =
      (jsonDecode(widget.session.ratings) as Map<String, dynamic>).cast<String, int>();

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    await widget.services.db
        .updateSession(widget.session.id, effort: _effort, note: _note.text, ratings: _ratings);
    if (mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final stats = SessionStats.of(widget.session);
    return Scaffold(
      appBar: AppBar(title: Text(l.summary)),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Text(_workout.title, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 8),
        _line(l.sessionTime, formatClock(widget.session.activeMs)),
        _line(l.rounds, l.roundsOf(stats.workDone, stats.workTotal)),
        if (stats.skipped > 0) _line(l.skippedCount, '${stats.skipped}'),
        const SizedBox(height: 16),
        Text('${l.effort}: ${_effort ?? l.notSet}', style: Theme.of(context).textTheme.titleMedium),
        Slider(
          min: 1,
          max: 10,
          divisions: 9,
          value: (_effort ?? 5).toDouble(),
          label: '${_effort ?? 5}',
          onChanged: (v) => setState(() => _effort = v.round()),
        ),
        TextField(controller: _note, maxLines: 3, decoration: InputDecoration(labelText: l.note)),
        if (_workout.selfRatingCriteria.isNotEmpty) ...[
          const SizedBox(height: 16),
          Text(l.selfRating, style: Theme.of(context).textTheme.titleMedium),
          for (final criterion in _workout.selfRatingCriteria) ...[
            const SizedBox(height: 8),
            Text(criterion),
            SegmentedButton<int>(
              emptySelectionAllowed: true,
              showSelectedIcon: false,
              segments: [for (var i = 1; i <= 5; i++) ButtonSegment(value: i, label: Text('$i'))],
              selected: {?_ratings[criterion]},
              onSelectionChanged: (s) => setState(() {
                if (s.isEmpty) {
                  _ratings.remove(criterion);
                } else {
                  _ratings[criterion] = s.first;
                }
              }),
            ),
          ],
        ],
        const SizedBox(height: 24),
        FilledButton(onPressed: _save, child: Padding(padding: const EdgeInsets.all(16), child: Text(l.save))),
      ]),
    );
  }

  Widget _line(String label, String value) => ListTile(
        dense: true,
        contentPadding: EdgeInsets.zero,
        title: Text(label),
        trailing: Text(value, style: Theme.of(context).textTheme.titleMedium),
      );
}
