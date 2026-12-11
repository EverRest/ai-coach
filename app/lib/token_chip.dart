/// Chips that name a move and open its library item (FR-008).
library;

import 'package:flutter/material.dart';
import 'package:movement_library/movement_library.dart';
import 'package:player_engine/player_engine.dart';

import 'screens/item_screen.dart';
import 'services.dart';

/// The item of [id]. A body punch (`3b`) uses the item of its base token (`3`).
LibraryItem? itemFor(Library lib, String id) {
  final base = findToken(id)?.id;
  return lib.byToken(id) ?? (base == null ? null : lib.byToken(base));
}

/// A chip for one token. It links to the item only when [linked] and an item exists.
class TokenChip extends StatelessWidget {
  const TokenChip(this.services, this.id, {this.linked = true, super.key});

  final AppServices services;
  final String id;
  final bool linked;

  @override
  Widget build(BuildContext context) {
    final item = linked ? itemFor(services.library, id) : null;
    return ActionChip(
      label: Text(tokenLabel(id)),
      onPressed: item == null
          ? null
          : () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => ItemScreen(services, item))),
    );
  }
}

/// All chips of a drill: punches, combinations (with arrows) and the exercise.
class DrillChips extends StatelessWidget {
  const DrillChips(this.services, this.drill, {this.linked = true, super.key});

  final AppServices services;
  final Drill drill;
  final bool linked;

  @override
  Widget build(BuildContext context) {
    Widget chip(String id) => TokenChip(services, id, linked: linked);
    return Wrap(
      spacing: 8,
      runSpacing: 4,
      alignment: WrapAlignment.center,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        for (final p in drill.punches ?? const <String>[]) chip(p),
        for (final c in drill.combos ?? const <String>[])
          for (final (i, id) in c.split('-').indexed) ...[if (i > 0) const Text('→'), chip(id)],
        if (drill.exercise != null) chip(drill.exercise!),
      ],
    );
  }
}
