import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:player_engine/player_engine.dart';

import '../format.dart';
import '../l10n/app_localizations.dart';
import '../services.dart';
import '../token_chip.dart';
import 'editor_screen.dart';
import 'import_screen.dart';

import 'package:uuid/uuid.dart';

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

class WorkoutsScreen extends StatefulWidget {
  const WorkoutsScreen(this.services, {super.key});

  final AppServices services;

  @override
  State<WorkoutsScreen> createState() => _WorkoutsScreenState();
}

class _WorkoutsScreenState extends State<WorkoutsScreen> {
  late final Future<List<Loaded>> _presets = loadBundledWorkouts();
  List<Loaded> _mine = const [];

  AppServices get services => widget.services;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  Future<void> _reload() async {
    final mine = await services.db.myWorkouts();
    if (mounted) setState(() => _mine = [for (final json in mine) Loaded(json)]);
  }

  Future<void> _open(Widget screen) async {
    await Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => screen));
    await _reload();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    Widget tile(Loaded item, {bool mine = false}) => ListTile(
      title: Text(item.json['title'] as String? ?? '?'),
      subtitle: Text(_subtitle(l, item)),
      trailing: mine
          ? IconButton(
              tooltip: l.delete,
              icon: const Icon(Icons.delete_outline),
              onPressed: () async {
                final photo = await services.db.deleteUserWorkout(item.json['id'] as String);
                if (photo != null) {
                  final file = File('${(await services.photoDir()).path}/$photo');
                  if (await file.exists()) await file.delete();
                }
                await _reload();
              },
            )
          : Icon(item.result.isValid ? Icons.chevron_right : Icons.error_outline),
      onTap: () => _open(WorkoutDetailScreen(services, item, mine: mine)),
    );
    return Scaffold(
      appBar: AppBar(
        title: Text(l.workouts),
        actions: [
          IconButton(
            tooltip: l.importTitle,
            icon: const Icon(Icons.download),
            onPressed: () => _open(ImportScreen(services)),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.add),
        label: Text(l.newWorkout),
        onPressed: () => _open(EditorScreen(services, newWorkoutDraft(const Uuid().v4(), l.newWorkout))),
      ),
      body: FutureBuilder(
        future: _presets,
        builder: (context, snapshot) => ListView(
          padding: const EdgeInsets.only(bottom: 88),
          children: [
            for (final item in snapshot.data ?? const <Loaded>[]) tile(item),
            if (_mine.isNotEmpty) ...[
              ListTile(title: Text(l.myWorkouts, style: Theme.of(context).textTheme.titleMedium)),
              for (final item in _mine) tile(item, mine: true),
            ],
          ],
        ),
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
  const WorkoutDetailScreen(this.services, this.item, {this.mine = false, super.key});

  final AppServices services;
  final Loaded item;

  /// A user workout is edited in place. A preset is copied first (FR-011).
  final bool mine;

  Future<void> _edit(BuildContext context) async {
    final json = {...item.json};
    if (!mine) json['id'] = const Uuid().v4();
    final saved = await Navigator.of(context).push(
      MaterialPageRoute<bool>(
        builder: (_) => EditorScreen(
          services,
          json,
          source: mine ? 'created' : 'copy',
          copiedFrom: mine ? null : item.json['id'] as String?,
        ),
      ),
    );
    // The detail shows the old values, so go back to the list.
    if ((saved ?? false) && context.mounted && Navigator.of(context).canPop()) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final valid = item.result.isValid;
    final w = valid ? item.workout : null;
    return Scaffold(
      appBar: AppBar(
        title: Text(item.json['title'] as String? ?? '?'),
        actions: [
          if (w != null)
            IconButton(
              tooltip: mine ? l.edit : l.copyAndEdit,
              icon: Icon(mine ? Icons.edit : Icons.copy),
              onPressed: () => _edit(context),
            ),
        ],
      ),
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
