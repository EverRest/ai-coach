import 'package:flutter/material.dart';
import 'package:player_engine/player_engine.dart';

import '../format.dart';
import '../l10n/app_localizations.dart';
import '../services.dart';
import 'draft_fields.dart';
import 'editor_labels.dart';
import 'segment_editor_screen.dart';
import 'workouts_screen.dart';

/// Edits a copy of [workout] and saves it as a user workout (FR-009 to FR-012).
class EditorScreen extends StatefulWidget {
  const EditorScreen(this.services, this.workout, {this.source = 'created', this.copiedFrom, this.sourceRef, super.key});

  final AppServices services;
  final Map<String, dynamic> workout;
  final String source;
  final String? copiedFrom;

  /// Called at the first save of an import draft, to keep its source.
  final Future<String> Function()? sourceRef;

  @override
  State<EditorScreen> createState() => _EditorScreenState();
}

class _EditorScreenState extends State<EditorScreen> {
  late final Map<String, dynamic> _draft = deepCopy(widget.workout);

  void _changed() => setState(() {});

  Future<void> _save() async {
    await widget.services.db.saveUserWorkout(
      _draft,
      source: widget.source,
      copiedFrom: widget.copiedFrom,
      sourceRef: await widget.sourceRef?.call(),
    );
    if (mounted) Navigator.of(context).pop(true);
  }

  void _menu(List<dynamic> list, int i, String action) {
    switch (action) {
      case 'up':
        moveItem(list, i, -1);
      case 'down':
        moveItem(list, i, 1);
      case 'duplicate':
        duplicateItem(list, i);
      case 'delete':
        list.removeAt(i);
    }
    _changed();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final result = validate(_draft);
    final errors = {for (final e in result.errors) e.path: e.message};
    final blocks = _draft['blocks'] as List<dynamic>;
    final labels = (up: l.moveUp, down: l.moveDown, duplicate: l.duplicate, delete: l.delete);

    return Scaffold(
      appBar: AppBar(title: Text(l.editWorkout)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          DraftField(_draft, 'title', l.fieldTitle, error: errors['title'], onChanged: _changed),
          DropdownButtonFormField<String>(
            initialValue: _draft['level'] as String?,
            decoration: InputDecoration(labelText: l.filterLevel),
            items: [for (final v in Level.values) DropdownMenuItem(value: v.name, child: Text(levelName(l, v)))],
            onChanged: (v) {
              _draft['level'] = v;
              _changed();
            },
          ),
          for (final (b, block) in blocks.cast<Map<String, dynamic>>().indexed)
            Card(
              key: ObjectKey(block),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: DraftField(
                            block,
                            'title',
                            l.fieldTitle,
                            error: errors['blocks[$b].title'],
                            onChanged: _changed,
                          ),
                        ),
                        ItemMenu(labels: labels, canDelete: blocks.length > 1, onSelected: (a) => _menu(blocks, b, a)),
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: DraftField(
                            block,
                            'repeat',
                            l.fieldRepeat,
                            number: true,
                            error: errors['blocks[$b].repeat'],
                            onChanged: _changed,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: DraftField(
                            block,
                            'rest_between_s',
                            l.fieldRestBetween,
                            number: true,
                            error: errors['blocks[$b].rest_between_s'],
                            onChanged: _changed,
                          ),
                        ),
                      ],
                    ),
                    for (final (i, segment)
                        in (block['segments'] as List<dynamic>).cast<Map<String, dynamic>>().indexed)
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        title: Text(_summary(l, segment)),
                        subtitle: errors.keys.any((k) => k.startsWith('blocks[$b].segments[$i]'))
                            ? Text(
                                errors.entries.firstWhere((e) => e.key.startsWith('blocks[$b].segments[$i]')).value,
                                style: TextStyle(color: Theme.of(context).colorScheme.error),
                              )
                            : null,
                        trailing: ItemMenu(
                          labels: labels,
                          canDelete: (block['segments'] as List<dynamic>).length > 1,
                          onSelected: (a) => _menu(block['segments'] as List<dynamic>, i, a),
                        ),
                        onTap: () async {
                          final stance = await widget.services.db.stance();
                          if (!context.mounted) return;
                          await Navigator.of(context).push(
                            MaterialPageRoute<void>(
                              builder: (_) => SegmentEditorScreen(_draft, segment, 'blocks[$b].segments[$i]', stance),
                            ),
                          );
                          _changed();
                        },
                      ),
                    TextButton(
                      onPressed: () {
                        (block['segments'] as List<dynamic>).add(newSegment());
                        _changed();
                      },
                      child: Text(l.addSegment),
                    ),
                  ],
                ),
              ),
            ),
          TextButton(
            onPressed: () {
              blocks.add(newBlock('${blocks.length + 1}'));
              _changed();
            },
            child: Text(l.addBlock),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (result.isValid)
                Text(l.totalDuration(formatClock(expand(Workout.fromJson(_draft)).totalMs)))
              else
                Text('${result.errors.first}', style: TextStyle(color: Theme.of(context).colorScheme.error)),
              const SizedBox(height: 8),
              FilledButton(onPressed: result.isValid ? _save : null, child: Text(l.save)),
            ],
          ),
        ),
      ),
    );
  }

  String _summary(AppLocalizations l, Map<String, dynamic> segment) {
    final d = segment['duration_s'];
    final kind = SegmentKind.values.where((k) => k.name == segment['kind']).firstOrNull;
    return '${kind == null ? segment['kind'] : kindName(l, kind)} · ${d is int ? formatClock(d * 1000) : '?'}';
  }
}
