import 'package:flutter/material.dart';
import 'package:player_engine/player_engine.dart';

import '../l10n/app_localizations.dart';
import '../services.dart';
import 'program_screen.dart';
import 'workouts_screen.dart';

/// Programs and single workouts with filters (FR-006).
class CatalogScreen extends StatefulWidget {
  const CatalogScreen(this.services, {super.key});

  final AppServices services;

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  Level? _level;
  String? _goal;
  String? _style;
  Equipment? _equipment;
  int? _maxMinutes;
  int? _sessions;
  late final Future<List<Loaded>> _workouts = loadBundledWorkouts();

  Widget _filter<T>(String label, T? value, Iterable<T> options, String Function(T) name, ValueChanged<T?> onChanged) =>
      DropdownButton<T?>(
        value: value,
        onChanged: (v) => setState(() => onChanged(v)),
        items: [
          DropdownMenuItem(value: null, child: Text('$label: ${AppLocalizations.of(context).filterAny}')),
          for (final o in options) DropdownMenuItem(value: o, child: Text(name(o))),
        ],
      );

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final all = widget.services.programs;
    final filter = CatalogFilter(
      level: _level,
      goal: _goal,
      style: _style,
      equipment: _equipment,
      maxMinutes: _maxMinutes,
      sessionsPerWeek: _sessions,
    );
    final programs = filterPrograms(all, filter);
    final heading = Theme.of(context).textTheme.titleMedium;
    return Scaffold(
      appBar: AppBar(title: Text(l.catalog)),
      body: FutureBuilder(
        future: _workouts,
        builder: (context, snapshot) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Wrap(
              spacing: 16,
              children: [
                _filter(l.filterLevel, _level, Level.values, (v) => levelName(l, v), (v) => _level = v),
                _filter(l.filterGoal, _goal, {for (final p in all) p.goal}, (v) => v, (v) => _goal = v),
                _filter(l.filterStyle, _style, {for (final p in all) ...p.styleTags}, (v) => v, (v) => _style = v),
                _filter(
                  l.filterEquipment,
                  _equipment,
                  Equipment.values,
                  (v) => equipmentName(l, v),
                  (v) => _equipment = v,
                ),
                _filter(l.filterDuration, _maxMinutes, const [20, 45, 90], l.upToMinutes, (v) => _maxMinutes = v),
                _filter(l.filterSessions, _sessions, const [2, 3, 4, 5], l.perWeek, (v) => _sessions = v),
              ],
            ),
            const SizedBox(height: 8),
            Text(l.programs, style: heading),
            if (programs.isEmpty) Padding(padding: const EdgeInsets.all(8), child: Text(l.noPrograms)),
            for (final p in programs)
              ListTile(
                title: Text(p.title),
                subtitle: Text('${levelName(l, p.level)} · ${l.perWeek(sessionsPerWeek(p))}'),
                onTap: () =>
                    Navigator.of(context)
                        .push(MaterialPageRoute<void>(builder: (_) => ProgramScreen(widget.services, p))),
              ),
            const SizedBox(height: 8),
            Text(l.workouts, style: heading),
            for (final item in snapshot.data ?? const <Loaded>[])
              if (item.result.isValid && matchesWorkout(item.workout, filter))
                ListTile(
                  title: Text(item.workout.title),
                  subtitle: Text(levelName(l, item.workout.level)),
                  onTap: () =>
                      Navigator.of(context)
                          .push(MaterialPageRoute<void>(builder: (_) => WorkoutDetailScreen(widget.services, item))),
                ),
          ],
        ),
      ),
    );
  }
}
