import 'package:flutter/material.dart';
import 'package:movement_library/movement_library.dart';
import 'package:player_engine/player_engine.dart';

import '../l10n/app_localizations.dart';
import '../services.dart';
import 'item_screen.dart';
import 'library_screen.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen(this.services, this.category, {super.key});

  final AppServices services;
  final Category category;

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  Map<String, String> _mastery = {};
  Stance _stance = Stance.orthodox;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  Future<void> _reload() async {
    final (m, stance) = (await widget.services.db.allMastery(), await widget.services.db.stance());
    if (mounted) {
      setState(() {
        _mastery = m;
        _stance = stance;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final items = widget.services.library.byCategory(widget.category);
    return Scaffold(
      appBar: AppBar(title: Text(categoryName(l, widget.category))),
      body: ListView(
        children: [
          ListTile(
            dense: true,
            title: Text(l.masteredCount(items.where((i) => _mastery[i.token] == 'mastered').length, items.length)),
          ),
          for (final item in items)
            ListTile(
              title: Text(item.name),
              subtitle: Text(resolveSides(item.summary, _stance)),
              trailing: switch (_mastery[item.token]) {
                'mastered' => const Icon(Icons.check_circle),
                'stable' => const Icon(Icons.adjust),
                'learning' => const Icon(Icons.timelapse),
                _ => null,
              },
              onTap: () async {
                await Navigator.of(context)
                    .push(MaterialPageRoute<void>(builder: (_) => ItemScreen(widget.services, item)));
                await _reload();
              },
            ),
        ],
      ),
    );
  }
}
