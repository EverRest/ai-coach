import 'package:flutter/material.dart';
import 'package:player_engine/player_engine.dart';

import '../format.dart';
import '../l10n/app_localizations.dart';
import '../services.dart';

class QuickTimerScreen extends StatefulWidget {
  const QuickTimerScreen(this.services, {super.key});

  final AppServices services;

  @override
  State<QuickTimerScreen> createState() => _QuickTimerScreenState();
}

class _QuickTimerScreenState extends State<QuickTimerScreen> {
  QuickTimer? _t;

  @override
  void initState() {
    super.initState();
    widget.services.db.quickTimer().then((t) {
      if (mounted) setState(() => _t = t);
    });
  }

  String _label(AppLocalizations l, String id, QuickTimer t) =>
      id == 'tabata' ? l.presetTabata : '${t.rounds} × ${formatClock(t.workS * 1000)}';

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final t = _t;
    return Scaffold(
      appBar: AppBar(title: Text(l.quickTimer)),
      body: t == null
          ? const SizedBox.shrink()
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Wrap(
                  spacing: 8,
                  children: [
                    for (final e in quickTimerPresets.entries)
                      ActionChip(label: Text(_label(l, e.key, e.value)), onPressed: () => setState(() => _t = e.value)),
                  ],
                ),
                const SizedBox(height: 16),
                _Stepper(
                  l.rounds,
                  '${t.rounds}',
                  1,
                  1,
                  100,
                  t.rounds,
                  (v) => setState(
                    () => _t = (rounds: v, workS: t.workS, restS: t.restS, prepS: t.prepS, warningS: t.warningS),
                  ),
                ),
                _Stepper(
                  l.workTime,
                  formatClock(t.workS * 1000),
                  5,
                  5,
                  3600,
                  t.workS,
                  (v) => setState(
                    () => _t = (rounds: t.rounds, workS: v, restS: t.restS, prepS: t.prepS, warningS: t.warningS),
                  ),
                ),
                _Stepper(
                  l.restTime,
                  formatClock(t.restS * 1000),
                  5,
                  0,
                  600,
                  t.restS,
                  (v) => setState(
                    () => _t = (rounds: t.rounds, workS: t.workS, restS: v, prepS: t.prepS, warningS: t.warningS),
                  ),
                ),
                _Stepper(
                  l.prepTime,
                  formatClock(t.prepS * 1000),
                  5,
                  0,
                  60,
                  t.prepS,
                  (v) => setState(
                    () => _t = (rounds: t.rounds, workS: t.workS, restS: t.restS, prepS: v, warningS: t.warningS),
                  ),
                ),
                _Stepper(
                  l.warningTime,
                  formatClock(t.warningS * 1000),
                  5,
                  0,
                  60,
                  t.warningS,
                  (v) => setState(
                    () => _t = (rounds: t.rounds, workS: t.workS, restS: t.restS, prepS: t.prepS, warningS: v),
                  ),
                ),
                const SizedBox(height: 24),
                FilledButton(
                  onPressed: () async {
                    await widget.services.db.setQuickTimer(t);
                    if (!context.mounted) return;
                    await widget.services.run(context, quickTimerWorkout(t, prepTitle: l.prepTime, roundsTitle: l.rounds));
                  },
                  child: Padding(padding: const EdgeInsets.all(16), child: Text(l.start)),
                ),
              ],
            ),
    );
  }
}

class _Stepper extends StatelessWidget {
  const _Stepper(this.label, this.shown, this.step, this.min, this.max, this.value, this.onChanged);

  final String label;
  final String shown;
  final int step, min, max, value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) => ListTile(
    title: Text(label),
    trailing: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: const Icon(Icons.remove_circle_outline),
          onPressed: value - step >= min ? () => onChanged(value - step) : null,
        ),
        SizedBox(
          width: 64,
          child: Text(shown, textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleLarge),
        ),
        IconButton(
          icon: const Icon(Icons.add_circle_outline),
          onPressed: value + step <= max ? () => onChanged(value + step) : null,
        ),
      ],
    ),
  );
}
