import 'package:flutter/material.dart';
import 'package:movement_library/movement_library.dart';
import 'package:player_engine/player_engine.dart';

import '../clip_view.dart';
import '../l10n/app_localizations.dart';
import '../services.dart';
import 'workouts_screen.dart';

class ItemScreen extends StatefulWidget {
  const ItemScreen(this.services, this.item, {super.key});

  final AppServices services;
  final LibraryItem item;

  @override
  State<ItemScreen> createState() => _ItemScreenState();
}

class _ItemScreenState extends State<ItemScreen> {
  Stance? _stance;
  String? _mastery;

  @override
  void initState() {
    super.initState();
    widget.services.db.stance().then((s) {
      if (mounted) setState(() => _stance = s);
    });
    widget.services.db.allMastery().then((m) {
      if (mounted) setState(() => _mastery = m[widget.item.token]);
    });
  }

  Future<void> _setStance(Stance s) async {
    setState(() => _stance = s);
    await widget.services.db.setStance(s);
  }

  Future<void> _setMastery(String? status) async {
    setState(() => _mastery = status);
    await widget.services.db.setMastery(widget.item.token, status);
  }

  void _train(AppLocalizations l) {
    final workout = trainWorkout(
      widget.item,
      title: l.trainTitle,
      roundTitles: [l.trainRound1, l.trainRound2, l.trainRound3],
    );
    Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => WorkoutDetailScreen(widget.services, Loaded(workout.toJson()))));
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final stance = _stance;
    final item = widget.item;
    if (stance == null) return Scaffold(appBar: AppBar(title: Text(item.name)));
    String t(String s) => resolveSides(s, stance);
    final text = Theme.of(context).textTheme;

    Widget section(String title, List<String> lines, {bool numbered = false}) {
      if (lines.isEmpty) return const SizedBox.shrink();
      return Padding(
        padding: const EdgeInsets.only(top: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: text.titleMedium),
            for (final (i, line) in lines.indexed)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(numbered ? '${i + 1}. ${t(line)}' : '• ${t(line)}'),
              ),
          ],
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text(item.name)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(t(item.summary), style: text.bodyLarge),
          const SizedBox(height: 12),
          SegmentedButton<Stance>(
            segments: [
              ButtonSegment(value: Stance.orthodox, label: Text(l.orthodox)),
              ButtonSegment(value: Stance.southpaw, label: Text(l.southpaw)),
            ],
            selected: {stance},
            onSelectionChanged: (s) => _setStance(s.first),
          ),
          const SizedBox(height: 12),
          Text(l.masteryTitle, style: text.titleMedium),
          Wrap(
            spacing: 8,
            children: [
              for (final (status, label) in [
                (null, l.masteryNone),
                ('learning', l.masteryLearning),
                ('stable', l.masteryStable),
                ('mastered', l.masteryMastered),
              ])
                ChoiceChip(label: Text(label), selected: _mastery == status, onSelected: (_) => _setMastery(status)),
            ],
          ),
          if (item.clips.isNotEmpty) ...[
            const SizedBox(height: 12),
            ClipView(clips: item.clips, mirrored: stance == Stance.southpaw),
          ],
          section(l.sectionSteps, item.steps, numbered: true),
          section(l.sectionFeel, item.feel),
          section(l.sectionMistakes, item.mistakes),
          section(l.sectionNuances, item.nuances),
          section(l.sectionSelfCheck, item.selfCheck),
          section(l.sectionSafety, item.safety),
        ],
      ),
      // Always in view, also for a long item.
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
            onPressed: () => _train(l),
            child: Padding(padding: const EdgeInsets.all(12), child: Text(l.trainThis)),
          ),
        ),
      ),
    );
  }
}
