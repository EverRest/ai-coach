library;

import 'item.dart';

class Library {
  Library(this.items) {
    for (final i in items) {
      if (_byToken.containsKey(i.token)) throw FormatException('Duplicate token: ${i.token}');
      _byToken[i.token] = i;
    }
  }

  factory Library.fromJson(Map<String, dynamic> json) {
    if (json['version'] != 1) throw FormatException('Unsupported library version: ${json['version']}');
    return Library([
      for (final i in json['items'] as List<dynamic>) LibraryItem.fromJson(i as Map<String, dynamic>),
    ]);
  }

  final List<LibraryItem> items;
  final _byToken = <String, LibraryItem>{};

  LibraryItem? byToken(String token) => _byToken[token];

  List<LibraryItem> byCategory(Category c) => [for (final i in items) if (i.category == c) i];

  /// Items whose name or alias contains [query], ignoring case. A blank query finds nothing.
  List<LibraryItem> search(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return const [];
    return [
      for (final i in items)
        if ([i.name, ...i.aliases].any((t) => t.toLowerCase().contains(q))) i,
    ];
  }
}
