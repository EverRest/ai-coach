import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:player_engine/player_engine.dart';

import '../format.dart';
import '../l10n/app_localizations.dart';
import '../player_controller.dart';
import '../services.dart';
import '../token_chip.dart';
import 'workouts_screen.dart';

const _workColor = Color(0xFF1B5E20);
const _restColor = Color(0xFF0D47A1);
const _prepColor = Color(0xFFE65100);
const _doneColor = Color(0xFF37474F);

class PlayerScreen extends StatefulWidget {
  const PlayerScreen({super.key, required this.controller, this.onStanceChanged, required this.services});

  final PlayerController controller;

  /// Paused drill chips open the library through it.
  final AppServices services;

  /// Called when the user changes the stance during the workout, to store it.
  final ValueChanged<Stance>? onStanceChanged;

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  PlayerController get c => widget.controller;

  /// The controls stay locked while the workout runs (FR-024). A long press unlocks them.
  bool _unlocked = false;
  Timer? _relock;

  void _touch() {
    setState(() => _unlocked = true);
    _relock?.cancel();
    _relock = Timer(const Duration(seconds: 5), () {
      if (mounted) setState(() => _unlocked = false);
    });
  }

  @override
  void initState() {
    super.initState();
    unawaited(c.start());
  }

  @override
  void dispose() {
    _relock?.cancel();
    c.stop();
    c.dispose();
    super.dispose();
  }

  bool get _over => c.state == PlayerState.finished || c.state == PlayerState.stopped;

  Future<void> _confirmStop() async {
    final l = AppLocalizations.of(context);
    c.pause();
    final stop = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l.stopTitle),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(l.keepTraining)),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: Text(l.stop)),
        ],
      ),
    );
    if (stop ?? false) {
      c.stop();
      if (mounted) Navigator.of(context).pop();
    } else {
      c.resume();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return ListenableBuilder(
      listenable: c,
      builder: (context, _) {
        final v = c.view;
        final done = c.state == PlayerState.finished;
        final paused = c.state == PlayerState.paused;
        final color = done
            ? _doneColor
            : switch (v.kind) {
                SegmentKind.work => _workColor,
                SegmentKind.rest => _restColor,
                SegmentKind.prep => _prepColor,
              };
        return PopScope(
          canPop: _over,
          onPopInvokedWithResult: (didPop, _) {
            if (!didPop) unawaited(_confirmStop());
          },
          child: Scaffold(
            backgroundColor: color,
            body: DefaultTextStyle.merge(
              style: const TextStyle(color: Colors.white),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              v.repCount > 1 ? '${v.blockTitle}  ${l.repCounter(v.rep, v.repCount)}' : v.blockTitle,
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.white),
                            ),
                          ),
                          IconButton(
                            tooltip: l.overview,
                            icon: const Icon(Icons.list, color: Colors.white),
                            onPressed: () => _showOverview(context, v),
                          ),
                        ],
                      ),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              _phaseName(l, v.kind, done),
                              style: Theme.of(context).textTheme.headlineMedium
                                  ?.copyWith(color: Colors.white, letterSpacing: 4),
                            ),
                            // The time shrinks and the details scroll, so a small phone or big text still fits.
                            Flexible(
                              flex: 3,
                              child: FittedBox(
                                child: Text(
                                  formatClock(v.remainingMs),
                                  style: const TextStyle(
                                    fontSize: 160,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                    fontFeatures: [FontFeature.tabularFigures()],
                                  ),
                                ),
                              ),
                            ),
                            if (!done)
                              Flexible(
                                flex: 2,
                                child: SingleChildScrollView(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: _details(context, l, v, paused),
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
                      if (!done && v.next != null)
                        Text(
                          l.nextUp(_nextName(l, v.next!)),
                          style: const TextStyle(color: Colors.white70, fontSize: 18),
                        ),
                      const SizedBox(height: 12),
                      _controls(l, done, paused),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  List<Widget> _details(BuildContext context, AppLocalizations l, PlayerView v, bool paused) => [
    if (v.equipment != null)
      Text(
        equipmentName(l, v.equipment!),
        style: Theme.of(context).textTheme.titleLarge?.copyWith(color: Colors.white),
      ),
    if (v.drill != null)
      Padding(
        padding: const EdgeInsets.only(top: 8),
        child: DrillChips(widget.services, v.drill!, linked: paused),
      ),
    if (v.partner) Chip(avatar: const Icon(Icons.people), label: Text(l.partnerNeeded)),
    if (v.note != null)
      Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Text(v.note!, textAlign: TextAlign.center),
      ),
  ];

  Widget _controls(AppLocalizations l, bool done, bool paused) {
    if (done) {
      return FilledButton(
        onPressed: () => Navigator.of(context).pop(),
        child: Padding(padding: const EdgeInsets.all(12), child: Text(l.close)),
      );
    }
    if (!paused && !_unlocked) return _lock(l);
    VoidCallback act(VoidCallback action) => () {
      _touch();
      action();
    };
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        IconButton.filledTonal(
          iconSize: 36,
          tooltip: l.restartSegment,
          icon: const Icon(Icons.replay),
          onPressed: act(c.restartSegment),
        ),
        IconButton.filled(
          iconSize: 48,
          tooltip: paused ? l.resume : l.pause,
          icon: Icon(paused ? Icons.play_arrow : Icons.pause),
          onPressed: act(paused ? c.resume : c.pause),
        ),
        IconButton.filledTonal(
          iconSize: 36,
          tooltip: l.skip,
          icon: const Icon(Icons.skip_next),
          onPressed: act(c.skip),
        ),
        IconButton.filledTonal(
          iconSize: 36,
          tooltip: l.stop,
          icon: const Icon(Icons.stop),
          onPressed: act(_confirmStop),
        ),
      ],
    );
  }

  Widget _lock(AppLocalizations l) {
    return Tooltip(
      message: l.holdToUnlock,
      triggerMode: TooltipTriggerMode.manual, // its own long press would win over ours
      child: RawGestureDetector(
        gestures: {
          LongPressGestureRecognizer: GestureRecognizerFactoryWithHandlers<LongPressGestureRecognizer>(
            () => LongPressGestureRecognizer(duration: const Duration(seconds: 1)),
            (r) => r.onLongPress = _touch,
          ),
        },
        child: const Padding(
          padding: EdgeInsets.all(16),
          child: Icon(Icons.lock, size: 48, color: Colors.white),
        ),
      ),
    );
  }

  String _phaseName(AppLocalizations l, SegmentKind k, bool done) => done
      ? l.phaseDone
      : switch (k) {
          SegmentKind.work => l.phaseWork,
          SegmentKind.rest => l.phaseRest,
          SegmentKind.prep => l.phasePrep,
        };

  String _nextName(AppLocalizations l, TimelineItem next) {
    final kind = _phaseName(l, next.segment.kind, false);
    final eq = next.segment.equipment;
    return eq == null ? kind : '$kind · ${equipmentName(l, eq)}';
  }

  void _showOverview(BuildContext context, PlayerView v) {
    final l = AppLocalizations.of(context);
    final t = c.timeline;
    showModalBottomSheet<void>(
      context: context,
      builder: (context) => ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            '${l.totalTime} ${formatClock(v.totalMs)} · ${l.timeLeft} ${formatClock(v.totalMs - v.elapsedMs)}',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          const SizedBox(height: 8),
          ListenableBuilder(
            listenable: c,
            builder: (context, _) => SegmentedButton<Stance>(
              showSelectedIcon: false,
              segments: [
                ButtonSegment(value: Stance.orthodox, label: Text(l.orthodox)),
                ButtonSegment(value: Stance.southpaw, label: Text(l.southpaw)),
              ],
              selected: {c.stance},
              onSelectionChanged: (s) {
                c.stance = s.first;
                widget.onStanceChanged?.call(s.first);
              },
            ),
          ),
          for (final (i, block) in _blocks(t).indexed)
            ListTile(
              dense: true,
              selected: block.index == v.item.blockIndex,
              leading: Icon(block.index == v.item.blockIndex ? Icons.play_arrow : Icons.circle_outlined, size: 16),
              title: Text(block.title),
              subtitle: Text(formatClock(block.durationMs)),
              key: ValueKey(i),
            ),
        ],
      ),
    );
  }

  /// Blocks with their total time on the timeline (repetitions and rests included).
  List<({int index, String title, int durationMs})> _blocks(Timeline t) {
    final byBlock = <int, ({String title, int ms})>{};
    for (final item in t.items) {
      final cur = byBlock[item.blockIndex];
      byBlock[item.blockIndex] = (title: item.blockTitle, ms: (cur?.ms ?? 0) + item.endMs - item.startMs);
    }
    return [for (final e in byBlock.entries) (index: e.key, title: e.value.title, durationMs: e.value.ms)];
  }
}
