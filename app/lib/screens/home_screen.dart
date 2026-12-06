import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../services.dart';
import 'history_screen.dart';
import 'quick_timer_screen.dart';
import 'workouts_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen(this.services, {super.key});

  final AppServices services;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _offerResume());
  }

  /// A run that the system closed is offered again (FR-023).
  Future<void> _offerResume() async {
    final run = await widget.services.db.loadRun();
    if (run == null || !mounted) return;
    final l = AppLocalizations.of(context);
    final resume = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l.resumeTitle),
        content: Text(l.resumeBody(run.workout.title)),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(l.discard)),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: Text(l.resume)),
        ],
      ),
    );
    if (resume ?? false) {
      if (mounted) await widget.services.run(context, run.workout, resumeFrom: run);
    } else {
      await widget.services.db.clearRun();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final services = widget.services;
    return Scaffold(
      appBar: AppBar(title: Text(l.appTitle)),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FilledButton.icon(
              icon: const Icon(Icons.timer),
              label: Padding(padding: const EdgeInsets.all(16), child: Text(l.quickTimer)),
              onPressed: () => Navigator.of(context)
                  .push(MaterialPageRoute<void>(builder: (_) => QuickTimerScreen(services))),
            ),
            const SizedBox(height: 16),
            FilledButton.tonalIcon(
              icon: const Icon(Icons.fitness_center),
              label: Padding(padding: const EdgeInsets.all(16), child: Text(l.workouts)),
              onPressed: () => Navigator.of(context)
                  .push(MaterialPageRoute<void>(builder: (_) => WorkoutsScreen(services))),
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              icon: const Icon(Icons.history),
              label: Padding(padding: const EdgeInsets.all(16), child: Text(l.history)),
              onPressed: () => Navigator.of(context)
                  .push(MaterialPageRoute<void>(builder: (_) => HistoryScreen(services))),
            ),
          ],
        ),
      ),
    );
  }
}
