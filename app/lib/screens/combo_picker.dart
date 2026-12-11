import 'package:flutter/material.dart';
import 'package:player_engine/player_engine.dart';

import '../l10n/app_localizations.dart';
import 'editor_labels.dart';

/// Pick tokens by category. Returns them joined by "-", or null (US4 scenario 4).
class ComboPicker extends StatefulWidget {
  const ComboPicker(this.stance, {super.key});

  final Stance stance;

  @override
  State<ComboPicker> createState() => _ComboPickerState();
}

class _ComboPickerState extends State<ComboPicker> {
  final _picked = <String>[];

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final combo = _picked.join('-');
    final categories = {for (final t in tokens) t.category};
    return Scaffold(
      appBar: AppBar(
        title: Text(l.pickMoves),
        actions: [
          TextButton(onPressed: () => setState(_picked.clear), child: Text(l.clear)),
          TextButton(onPressed: _picked.isEmpty ? null : () => Navigator.of(context).pop(combo), child: Text(l.done)),
        ],
      ),
      body: Column(
        children: [
          ListTile(
            title: Text(_picked.map(tokenLabel).join(' → ')),
            subtitle: Text(speakCombo(combo, widget.stance) ?? ''),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                for (final c in categories) ...[
                  Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: Text(tokenCategoryName(l, c), style: Theme.of(context).textTheme.titleSmall),
                  ),
                  Wrap(
                    spacing: 8,
                    children: [
                      for (final t in tokens.where((t) => t.category == c))
                        ActionChip(label: Text(t.name), onPressed: () => setState(() => _picked.add(t.id))),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}
