import 'package:flutter/material.dart';
import 'package:movement_library/movement_library.dart';

import '../l10n/app_localizations.dart';
import '../services.dart';
import 'category_screen.dart';
import 'item_screen.dart';

String categoryName(AppLocalizations l, Category c) => switch (c) {
  Category.stance => l.categoryStance,
  Category.punches => l.categoryPunches,
  Category.defense => l.categoryDefense,
  Category.footwork => l.categoryFootwork,
  Category.pivotsShifts => l.categoryPivotsShifts,
  Category.feints => l.categoryFeints,
  Category.combinations => l.categoryCombinations,
};

class LibraryScreen extends StatefulWidget {
  const LibraryScreen(this.services, {super.key});

  final AppServices services;

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  Map<String, String> _mastery = {};
  String _query = '';

  @override
  void initState() {
    super.initState();
    _reload();
  }

  Future<void> _reload() async {
    final m = await widget.services.db.allMastery();
    if (mounted) setState(() => _mastery = m);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final lib = widget.services.library;
    return Scaffold(
      appBar: AppBar(title: Text(l.library)),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: InputDecoration(prefixIcon: const Icon(Icons.search), hintText: l.searchLibrary),
              onChanged: (v) => setState(() => _query = v),
            ),
          ),
          if (_query.trim().isNotEmpty)
            ..._results(l, lib)
          else
            for (final c in Category.values)
              if (lib.byCategory(c).isNotEmpty)
                ListTile(
                  title: Text(categoryName(l, c)),
                  subtitle: Text(
                    l.masteredCount(
                      lib.byCategory(c).where((i) => _mastery[i.token] == 'mastered').length,
                      lib.byCategory(c).length,
                    ),
                  ),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () async {
                    await Navigator.of(context)
                        .push(MaterialPageRoute<void>(builder: (_) => CategoryScreen(widget.services, c)));
                    await _reload();
                  },
                ),
        ],
      ),
    );
  }

  List<Widget> _results(AppLocalizations l, Library lib) {
    final found = lib.search(_query);
    if (found.isEmpty) return [Padding(padding: const EdgeInsets.all(16), child: Text(l.noResults))];
    return [
      for (final item in found)
        ListTile(
          title: Text(item.name),
          subtitle: Text(categoryName(l, item.category)),
          onTap: () async {
            await Navigator.of(context)
                .push(MaterialPageRoute<void>(builder: (_) => ItemScreen(widget.services, item)));
            await _reload();
          },
        ),
    ];
  }
}
