import 'package:flutter/material.dart';
import 'package:player_engine/player_engine.dart';

import '../l10n/app_localizations.dart';
import '../db.dart';
import '../services.dart';
import '../today_card.dart';
import 'catalog_screen.dart';
import 'history_screen.dart';
import 'library_screen.dart';
import 'quick_timer_screen.dart';
import 'settings_screen.dart';
import 'setup_screen.dart';
import 'week_review_screen.dart';
import 'workouts_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen(this.services, {super.key});

  final AppServices services;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Enrollment? _enrollment;

  Future<void> _reload() async {
    final e = await widget.services.db.currentEnrollment();
    if (mounted) setState(() => _enrollment = e);
  }

  Future<void> _open(Widget screen) async {
    await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => screen));
    await _reload();
  }

  Future<void> _start(Workout workout) async {
    await widget.services.run(context, workout);
    await _reload();
  }

  @override
  void initState() {
    super.initState();
    _reload();
    WidgetsBinding.instance.addPostFrameCallback((_) => _firstRunOrResume());
  }

  Future<void> _firstRunOrResume() async {
    if (widget.services.askSetup && !await widget.services.db.setupDone()) {
      if (mounted) await _open(SetupScreen(widget.services));
      return;
    }
    await _offerResume();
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
      await _reload();
    } else {
      await widget.services.db.clearRun();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final services = widget.services;
    return Scaffold(
      appBar: AppBar(
        title: Text(l.appTitle),
        actions: [
          IconButton(
            tooltip: l.settings,
            icon: const Icon(Icons.settings),
            onPressed: () => _open(SettingsScreen(services)),
          ),
        ],
      ),
      body: Center(
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.all(24),
          children: [
            TodayCard(
              services,
              _enrollment,
              onStart: _start,
              onChoose: () => _open(CatalogScreen(services)),
              onReview: (p, e) => _open(WeekReviewScreen(services, p, e)),
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              icon: const Icon(Icons.timer),
              label: Padding(padding: const EdgeInsets.all(16), child: Text(l.quickTimer)),
              onPressed: () => _open(QuickTimerScreen(services)),
            ),
            const SizedBox(height: 16),
            FilledButton.tonalIcon(
              icon: const Icon(Icons.fitness_center),
              label: Padding(padding: const EdgeInsets.all(16), child: Text(l.workouts)),
              onPressed: () => _open(WorkoutsScreen(services)),
            ),
            const SizedBox(height: 16),
            FilledButton.tonalIcon(
              icon: const Icon(Icons.menu_book),
              label: Padding(padding: const EdgeInsets.all(16), child: Text(l.library)),
              onPressed: () => _open(LibraryScreen(services)),
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              icon: const Icon(Icons.history),
              label: Padding(padding: const EdgeInsets.all(16), child: Text(l.history)),
              onPressed: () => _open(HistoryScreen(services)),
            ),
          ],
        ),
      ),
    );
  }
}
