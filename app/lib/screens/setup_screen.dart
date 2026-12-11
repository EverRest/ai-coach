import 'package:flutter/material.dart';
import 'package:player_engine/player_engine.dart';

import '../l10n/app_localizations.dart';
import '../services.dart';
import 'program_screen.dart';
import 'workouts_screen.dart';

/// The first-run questions (FR-013). Also opened from the settings.
class SetupScreen extends StatefulWidget {
  const SetupScreen(this.services, {super.key});

  final AppServices services;

  @override
  State<SetupScreen> createState() => _SetupScreenState();
}

class _SetupScreenState extends State<SetupScreen> {
  Stance _stance = Stance.orthodox;
  Level _level = Level.beginner;
  final _equipment = <Equipment>{};
  int _sessions = 3;
  String? _style;
  List<Program>? _suggested;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final db = widget.services.db;
    final (stance, profile) = (await db.stance(), await db.profile());
    if (!mounted) return;
    setState(() {
      _stance = stance;
      if (profile != null) {
        _level = profile.level;
        _equipment.addAll(profile.equipment);
        _sessions = profile.sessionsPerWeek;
        _style = profile.style;
      }
    });
  }

  Future<void> _skip() async {
    await widget.services.db.setSetupDone();
    if (mounted) Navigator.of(context).pop();
  }

  Future<void> _submit() async {
    final db = widget.services.db;
    final profile = Profile(level: _level, equipment: _equipment, sessionsPerWeek: _sessions, style: _style);
    await db.setStance(_stance);
    await db.setProfile(profile);
    await db.setSetupDone();
    if (mounted) setState(() => _suggested = suggestPrograms(widget.services.programs, profile));
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final heading = Theme.of(context).textTheme.titleMedium;
    final suggested = _suggested;
    Widget title(String text) => Padding(
      padding: const EdgeInsets.only(top: 16, bottom: 8),
      child: Text(text, style: heading),
    );

    return Scaffold(
      appBar: AppBar(title: Text(l.setupTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: suggested != null
            ? [
                title(l.suggested),
                if (suggested.isEmpty) Text(l.noPrograms),
                for (final p in suggested)
                  ListTile(
                    title: Text(p.title),
                    subtitle: Text('${levelName(l, p.level)} · ${l.perWeek(sessionsPerWeek(p))}'),
                    onTap: () =>
                        Navigator.of(context)
                            .push(MaterialPageRoute<void>(builder: (_) => ProgramScreen(widget.services, p))),
                  ),
                TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(l.close)),
              ]
            : [
                title(l.stance),
                SegmentedButton<Stance>(
                  segments: [
                    ButtonSegment(value: Stance.orthodox, label: Text(l.orthodox)),
                    ButtonSegment(value: Stance.southpaw, label: Text(l.southpaw)),
                  ],
                  selected: {_stance},
                  onSelectionChanged: (s) => setState(() => _stance = s.first),
                ),
                title(l.filterLevel),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final v in Level.values)
                      ChoiceChip(
                        label: Text(levelName(l, v)),
                        selected: _level == v,
                        onSelected: (_) => setState(() => _level = v),
                      ),
                  ],
                ),
                title(l.setupEquipment),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final e in const [Equipment.bag, Equipment.rope, Equipment.pads])
                      FilterChip(
                        label: Text(equipmentName(l, e)),
                        selected: _equipment.contains(e),
                        onSelected: (v) => setState(() => v ? _equipment.add(e) : _equipment.remove(e)),
                      ),
                  ],
                ),
                title(l.setupSessions),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final n in const [2, 3, 4, 5])
                      ChoiceChip(
                        label: Text('$n'),
                        selected: _sessions == n,
                        onSelected: (_) => setState(() => _sessions = n),
                      ),
                  ],
                ),
                title(l.setupStyle),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final s in <String?>{null, for (final p in widget.services.programs) ...p.styleTags})
                      ChoiceChip(
                        label: Text(s ?? l.filterAny),
                        selected: _style == s,
                        onSelected: (_) => setState(() => _style = s),
                      ),
                  ],
                ),
                const SizedBox(height: 24),
                FilledButton(onPressed: _submit, child: Text(l.showPrograms)),
                TextButton(onPressed: _skip, child: Text(l.skip)),
              ],
      ),
    );
  }
}
