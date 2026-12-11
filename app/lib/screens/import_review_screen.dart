import 'dart:io';
import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:player_engine/player_engine.dart';
import 'package:uuid/uuid.dart';

import '../format.dart';
import '../import_client.dart';
import '../l10n/app_localizations.dart';
import '../services.dart';
import 'editor_screen.dart';

/// The user checks each draft, then edits or saves it (FR-005).
class ImportReviewScreen extends StatefulWidget {
  const ImportReviewScreen(this.services, this.result, {this.text = '', this.photo, super.key});

  final AppServices services;
  final ImportResult result;
  final String text;
  final Uint8List? photo;

  @override
  State<ImportReviewScreen> createState() => _ImportReviewScreenState();
}

class _ImportReviewScreenState extends State<ImportReviewScreen> {
  final _saved = <int>{};
  Future<String>? _ref;

  /// The photo is written once, when the first draft is saved.
  Future<String> _sourceRef() => _ref ??= () async {
    final photo = widget.photo;
    if (photo == null) return String.fromCharCodes(widget.text.runes.take(500));
    final dir = await widget.services.photoDir();
    await dir.create(recursive: true);
    final name = '${const Uuid().v4()}.${photo.first == 0x89 ? 'png' : 'jpg'}';
    await File('${dir.path}/$name').writeAsBytes(photo);
    return 'photo:$name';
  }();

  Future<void> _save(int i) async {
    await widget.services.db.saveUserWorkout(
      widget.result.workouts[i],
      source: 'import',
      sourceRef: await _sourceRef(),
    );
    if (mounted) setState(() => _saved.add(i));
  }

  Future<void> _edit(int i) async {
    final saved = await Navigator.of(context).push(
      MaterialPageRoute<bool>(
        builder: (_) =>
            EditorScreen(widget.services, widget.result.workouts[i], source: 'import', sourceRef: _sourceRef),
      ),
    );
    if ((saved ?? false) && mounted) setState(() => _saved.add(i));
  }

  Future<void> _confirmLeave() async {
    final l = AppLocalizations.of(context);
    final leave = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(l.discardDrafts),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: Text(l.keepEditing)),
          TextButton(onPressed: () => Navigator.pop(context, true), child: Text(l.discard)),
        ],
      ),
    );
    if ((leave ?? false) && mounted) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final photo = widget.photo;
    final warningColor = Theme.of(context).colorScheme.tertiary;
    return PopScope(
      canPop: _saved.length == widget.result.workouts.length,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _confirmLeave();
      },
      child: Scaffold(
        appBar: AppBar(title: Text(l.importReview)),
        body: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            if (photo != null) InteractiveViewer(child: Image.memory(photo, height: 280)),
            for (final (i, json) in widget.result.workouts.indexed)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(json['title'] as String, style: Theme.of(context).textTheme.titleMedium),
                      Text(l.totalDuration(formatClock(expand(Workout.fromJson(json)).totalMs))),
                      for (final b in Workout.fromJson(json).blocks)
                        Text('${b.repeat > 1 ? '${b.repeat} × ' : ''}${b.title}'),
                      for (final w in widget.result.warnings.where((w) => w.workout == i))
                        ListTile(
                          dense: true,
                          contentPadding: EdgeInsets.zero,
                          leading: Icon(Icons.warning_amber, color: warningColor),
                          title: Text(w.message),
                          subtitle: w.options.isEmpty ? null : Text(w.options.join(' · ')),
                        ),
                      if (_saved.contains(i))
                        Text(l.saved)
                      else
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TextButton(onPressed: () => _edit(i), child: Text(l.edit)),
                            FilledButton(onPressed: () => _save(i), child: Text(l.save)),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
