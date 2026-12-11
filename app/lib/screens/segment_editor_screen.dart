import 'package:flutter/material.dart';
import 'package:player_engine/player_engine.dart';

import '../l10n/app_localizations.dart';
import 'combo_picker.dart';
import 'draft_fields.dart';
import 'editor_labels.dart';
import 'workouts_screen.dart';

/// Every segment field of the workout schema (FR-009). It edits [segment] inside [draft].
class SegmentEditorScreen extends StatefulWidget {
  const SegmentEditorScreen(this.draft, this.segment, this.path, this.stance, {super.key});

  final Map<String, dynamic> draft;
  final Map<String, dynamic> segment;

  /// The JSON path of the segment, to find its errors.
  final String path;
  final Stance stance;

  @override
  State<SegmentEditorScreen> createState() => _SegmentEditorScreenState();
}

class _SegmentEditorScreenState extends State<SegmentEditorScreen> {
  Map<String, dynamic> get s => widget.segment;

  void _changed() => setState(() {});

  /// A pair field such as `cue_every_s: [min, max]`.
  Widget _pair(String key, String minLabel, String maxLabel, String? error) {
    final pair = (s[key] as List<dynamic>?) ?? [null, null];
    void set(int i, String text) {
      pair[i] = text.trim().isEmpty ? null : num.tryParse(text.trim()) ?? text;
      pair.every((v) => v == null) ? s.remove(key) : s[key] = pair;
      _changed();
    }

    Widget field(int i, String label) => Expanded(
      child: TextFormField(
        initialValue: pair[i]?.toString() ?? '',
        keyboardType: TextInputType.number,
        decoration: InputDecoration(labelText: label, errorText: i == 0 ? error : null, errorMaxLines: 3),
        onChanged: (v) => set(i, v),
      ),
    );
    return Row(children: [field(0, minLabel), const SizedBox(width: 16), field(1, maxLabel)]);
  }

  Widget _choice(String key, String label, List<Enum> values, String Function(Enum) name, String? error) =>
      DropdownButtonFormField<String>(
        initialValue: s[key] as String?,
        decoration: InputDecoration(labelText: label, errorText: error),
        items: [for (final v in values) DropdownMenuItem(value: v.name, child: Text(name(v)))],
        onChanged: (v) {
          s[key] = v;
          _changed();
        },
      );

  /// The list `s[group][key]`. [split] adds every picked token as its own entry.
  Widget _tokens(String group, String key, String label, String add, {bool split = false}) {
    final map = s[group] as Map<String, dynamic>?;
    final values = (map?[key] as List<dynamic>?) ?? const [];
    void write(List<dynamic> list) {
      final next = s[group] as Map<String, dynamic>? ?? <String, dynamic>{};
      list.isEmpty ? next.remove(key) : next[key] = list;
      next.isEmpty ? s.remove(group) : s[group] = next;
      _changed();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 12),
        Text(label),
        Wrap(
          spacing: 8,
          children: [
            for (final (i, v) in values.indexed)
              InputChip(
                label: Text('$v'.split('-').map(tokenLabel).join(' → ')),
                onDeleted: () => write([...values]..removeAt(i)),
              ),
            ActionChip(
              avatar: const Icon(Icons.add),
              label: Text(add),
              onPressed: () async {
                final combo = await _pick();
                if (combo != null) write([...values, if (split) ...combo.split('-') else combo]);
              },
            ),
          ],
        ),
      ],
    );
  }

  Future<String?> _pick() =>
      Navigator.of(context).push(MaterialPageRoute<String>(builder: (_) => ComboPicker(widget.stance)));

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final errors = {for (final e in validate(widget.draft).errors) e.path: e.message};
    String? at(String key) => errors['${widget.path}.$key'];
    final own = [
      for (final e in errors.entries)
        if (e.key.startsWith(widget.path)) '${e.key.substring(widget.path.length)} ${e.value}',
    ];
    final drill = s['drill'] as Map<String, dynamic>?;
    final script = (s['cue_script'] as List<dynamic>?) ?? const [];

    return Scaffold(
      appBar: AppBar(title: Text(l.editSegment)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (own.isNotEmpty) Text(own.first, style: TextStyle(color: Theme.of(context).colorScheme.error)),
          _choice('kind', l.fieldKind, SegmentKind.values, (v) => kindName(l, v as SegmentKind), at('kind')),
          DraftField(s, 'duration_s', l.fieldDuration, number: true, error: at('duration_s'), onChanged: _changed),
          _choice(
            'equipment',
            l.fieldEquipment,
            Equipment.values,
            (v) => equipmentName(l, v as Equipment),
            at('equipment'),
          ),
          _choice('cues', l.fieldCues, CueMode.values, (v) => cueModeName(l, v as CueMode), at('cues')),
          _pair('cue_every_s', l.fieldEveryMin, l.fieldEveryMax, at('cue_every_s')),
          DraftField(s, 'warning_s', l.fieldWarning, number: true, error: at('warning_s'), onChanged: _changed),
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l.fieldPartner),
            value: s['partner'] == true,
            onChanged: (v) {
              s['partner'] = v;
              _changed();
            },
          ),
          _pair('intensity', l.fieldIntensityMin, l.fieldIntensityMax, at('intensity')),
          DraftField(s, 'note', l.fieldNote, error: at('note'), onChanged: _changed),
          _tokens('drill', 'punches', l.drillPunches, l.addPunch, split: true),
          _tokens('drill', 'combos', l.drillCombos, l.addCombination),
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l.drillExercise),
            subtitle: drill?['exercise'] == null ? null : Text(tokenLabel(drill!['exercise'] as String)),
            trailing: drill?['exercise'] == null
                ? ActionChip(
                    label: Text(l.addExercise),
                    onPressed: () async {
                      final combo = await _pick();
                      if (combo == null) return;
                      (s['drill'] ??= <String, dynamic>{})['exercise'] = combo.split('-').first;
                      _changed();
                    },
                  )
                : IconButton(
                    tooltip: l.delete,
                    icon: const Icon(Icons.close),
                    onPressed: () {
                      drill!.remove('exercise');
                      if (drill.isEmpty) s.remove('drill');
                      _changed();
                    },
                  ),
          ),
          _tokens('cue_pool', 'combos', l.poolCombos, l.addCombination),
          _tokens('cue_pool', 'directions', l.poolDirections, l.addDirection, split: true),
          _tokens('cue_pool', 'rhythm', l.poolRhythm, l.addRhythm, split: true),
          const SizedBox(height: 12),
          Text(l.cueScript),
          for (final (i, c) in script.indexed)
            Row(
              key: ObjectKey(c),
              children: [
                SizedBox(
                  width: 80,
                  child: DraftField(c as Map<String, dynamic>, 'at_s', l.fieldAt, number: true, onChanged: _changed),
                ),
                const SizedBox(width: 16),
                Expanded(child: DraftField(c, 'say', l.fieldSay, onChanged: _changed)),
                IconButton(
                  tooltip: l.delete,
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    final next = [...script]..removeAt(i);
                    next.isEmpty ? s.remove('cue_script') : s['cue_script'] = next;
                    _changed();
                  },
                ),
              ],
            ),
          Align(
            alignment: Alignment.centerLeft,
            child: TextButton(
              onPressed: () {
                s['cue_script'] = [
                  ...script,
                  <String, dynamic>{'at_s': 0, 'say': ''},
                ];
                _changed();
              },
              child: Text(l.addCall),
            ),
          ),
        ],
      ),
    );
  }
}
