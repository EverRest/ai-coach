import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:player_engine/player_engine.dart';

import '../format.dart';
import '../l10n/app_localizations.dart';
import '../services.dart';
import 'workouts_screen.dart';

class ProgramScreen extends StatefulWidget {
  const ProgramScreen(this.services, this.program, {super.key});

  final AppServices services;
  final Program program;

  @override
  State<ProgramScreen> createState() => _ProgramScreenState();
}

class _ProgramScreenState extends State<ProgramScreen> {
  bool _isCurrent = false;

  @override
  void initState() {
    super.initState();
    widget.services.db.currentEnrollment().then((e) {
      if (mounted) setState(() => _isCurrent = e?.programId == widget.program.id && e?.completedAt == null);
    });
  }

  Future<void> _setCurrent() async {
    await widget.services.db.setCurrent(widget.program.id);
    if (mounted) Navigator.of(context).popUntil((r) => r.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final p = widget.program;
    final locale = Localizations.localeOf(context).toString();
    // 2024-01-01 is a Monday.
    String day(int d) => DateFormat.E(locale).format(DateTime(2024, 1, 1 + d));
    String line(String? id) {
      final w = id == null ? null : p.workouts[id];
      return w == null ? l.restDay : '${w.title} · ${formatClock(expand(w).totalMs)}';
    }

    return Scaffold(
      appBar: AppBar(title: Text(p.title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(p.description),
          const SizedBox(height: 8),
          Text('${levelName(l, p.level)} · ${p.equipment.map((e) => equipmentName(l, e)).join(', ')}'),
          for (final (i, week) in p.weeks.indexed)
            ExpansionTile(
              title: Text(l.weekTitle(i + 1)),
              subtitle: Text(week.focus),
              children: [
                for (final (d, id) in week.days.indexed)
                  ListTile(dense: true, leading: Text(day(d)), title: Text(line(id))),
              ],
            ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
            onPressed: _isCurrent ? null : _setCurrent,
            child: Text(_isCurrent ? l.currentProgram : l.setCurrent),
          ),
        ),
      ),
    );
  }
}
