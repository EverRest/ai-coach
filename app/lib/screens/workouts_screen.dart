import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:player_engine/player_engine.dart';

import '../format.dart';
import '../l10n/app_localizations.dart';
import '../services.dart';
import '../token_chip.dart';

String levelName(AppLocalizations l, Level level) => switch (level) {
  Level.beginner => l.levelBeginner,
  Level.intermediate => l.levelIntermediate,
  Level.advanced => l.levelAdvanced,
};

String equipmentName(AppLocalizations l, Equipment e) => switch (e) {
  Equipment.shadow => l.equipShadow,
  Equipment.bag => l.equipBag,
  Equipment.pads => l.equipPads,
  Equipment.rope => l.equipRope,
  Equipment.none => l.equipNone,
};

/// A bundled workout and its validation result.
class Loaded {
  Loaded(this.json) : result = validate(json);

  final Map<String, dynamic> json;
  final ValidationResult result;

  Workout get workout => Workout.fromJson(json);
}

Future<List<Loaded>> loadBundledWorkouts() async {
  final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
  final paths = manifest.listAssets().where((a) => a.startsWith('assets/workouts/') && a.endsWith('.json')).toList()
    ..sort();
  return [for (final path in paths) Loaded(jsonDecode(await rootBundle.loadString(path)) as Map<String, dynamic>)];
}

class WorkoutsScreen extends StatelessWidget {
  const WorkoutsScreen(this.services, {super.key});

  final AppServices services;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.workouts)),
      body: FutureBuilder(
        future: loadBundledWorkouts(),
        builder: (context, snapshot) {
          final items = snapshot.data ?? const <Loaded>[];
          return ListView(
            children: [
              for (final item in items)
                ListTile(
                  title: Text(item.json['title'] as String? ?? '?'),
                  subtitle: Text(_subtitle(l, item)),
                  trailing: item.result.isValid ? const Icon(Icons.chevron_right) : const Icon(Icons.error_outline),
                  onTap: () =>
                      Navigator.of(context)
                          .push(MaterialPageRoute<void>(builder: (_) => WorkoutDetailScreen(services, item))),
                ),
            ],
          );
        },
      ),
    );
  }

  String _subtitle(AppLocalizations l, Loaded item) {
    if (!item.result.isValid) return l.invalidWorkout(item.result.errors.first.toString());
    final w = item.workout;
    final equipment = w.equipment.map((e) => equipmentName(l, e)).join(', ');
    return '${levelName(l, w.level)} · ${formatClock(expand(w).totalMs)} · $equipment';
  }
}

class WorkoutDetailScreen extends StatelessWidget {
  const WorkoutDetailScreen(this.services, this.item, {super.key});

  final AppServices services;
  final Loaded item;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final valid = item.result.isValid;
    final w = valid ? item.workout : null;
    return Scaffold(
      appBar: AppBar(title: Text(item.json['title'] as String? ?? '?')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (w == null)
            Text(
              l.invalidWorkout(item.result.errors.first.toString()),
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            )
          else ...[
            Text(
              '${levelName(l, w.level)} · ${l.totalTime} ${formatClock(expand(w).totalMs)}',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            if (w.tips.isNotEmpty) ...[
              const SizedBox(height: 16),
              Text(l.tips, style: Theme.of(context).textTheme.titleSmall),
              for (final tip in w.tips) Text('• $tip'),
            ],
            const SizedBox(height: 16),
            Text(l.blocks, style: Theme.of(context).textTheme.titleSmall),
            for (final b in w.blocks)
              ListTile(
                dense: true,
                title: Text(b.title),
                subtitle: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(_blockLine(b)),
                    for (final s in b.segments)
                      if (s.drill != null)
                        Align(alignment: Alignment.centerLeft, child: DrillChips(services, s.drill!)),
                  ],
                ),
              ),
          ],
        ],
      ),
      // Always in view, also for a workout with many blocks.
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
            onPressed: w == null ? null : () => services.run(context, w),
            child: Padding(padding: const EdgeInsets.all(12), child: Text(l.start)),
          ),
        ),
      ),
    );
  }

  String _blockLine(Block b) {
    final each = b.segments.fold<int>(0, (sum, s) => sum + s.durationS);
    return '${b.repeat > 1 ? '${b.repeat} × ' : ''}${formatClock(each * 1000)}';
  }
}
