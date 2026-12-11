/// One library item. Schema: specs/002-movement-library/contracts/library-item.schema.json.
library;

enum Category {
  stance,
  punches,
  defense,
  footwork,
  pivotsShifts('pivots_shifts'),
  feints,
  combinations;

  const Category([String? key]) : _key = key;
  final String? _key;

  /// The name used in JSON and YAML.
  String get key => _key ?? name;

  static Category parse(Object? value) => values.firstWhere(
        (c) => c.key == value,
        orElse: () => throw FormatException('Unknown category: $value'),
      );
}

const _fields = {
  'token', 'category', 'name', 'summary', 'steps', 'feel', 'mistakes', 'nuances', //
  'self_check', 'safety', 'variants', 'related', 'aliases', 'tokens', 'clips',
};

class LibraryItem {
  LibraryItem({
    required this.token,
    required this.category,
    required this.name,
    required this.summary,
    required this.steps,
    this.feel = const [],
    this.mistakes = const [],
    this.nuances = const [],
    this.selfCheck = const [],
    this.safety = const [],
    this.variants = const [],
    this.related = const [],
    this.aliases = const [],
    this.tokens = const [],
    this.clips = const {},
  });

  factory LibraryItem.fromJson(Map<String, dynamic> m) {
    final unknown = m.keys.where((k) => !_fields.contains(k));
    if (unknown.isNotEmpty) throw FormatException('Unknown field: ${unknown.first}');
    String req(String k) {
      final v = m[k];
      if (v is String && v.isNotEmpty) return v;
      throw FormatException('Missing or empty "$k" in item ${m['token']}');
    }

    List<String> list(String k) => [
          for (final e in m[k] as List<dynamic>? ?? const [])
            e is String ? e : throw FormatException('"${m['token']}": "$k" must hold text only, got: $e'),
        ];
    final steps = m['steps'] is List ? list('steps') : <String>[];
    if (steps.isEmpty) throw FormatException('Item ${m['token']} needs at least one step');
    return LibraryItem(
      token: req('token'),
      category: Category.parse(m['category']),
      name: req('name'),
      summary: req('summary'),
      steps: steps,
      feel: list('feel'),
      mistakes: list('mistakes'),
      nuances: list('nuances'),
      selfCheck: list('self_check'),
      safety: list('safety'),
      variants: list('variants'),
      related: list('related'),
      aliases: list('aliases'),
      tokens: list('tokens'),
      clips: {
        for (final e in (m['clips'] as Map<String, dynamic>? ?? const {}).entries) e.key: e.value as String,
      },
    );
  }

  final String token;
  final Category category;
  final String name;
  final String summary;
  final List<String> steps;
  final List<String> feel;
  final List<String> mistakes;
  final List<String> nuances;
  final List<String> selfCheck;
  final List<String> safety;
  final List<String> variants;
  final List<String> related;
  final List<String> aliases;

  /// Combination items only: the ordered tokens.
  final List<String> tokens;

  /// Angle (`front`, `side`) to asset path.
  final Map<String, String> clips;

  Map<String, dynamic> toJson() => {
        'token': token,
        'category': category.key,
        'name': name,
        'summary': summary,
        'steps': steps,
        if (feel.isNotEmpty) 'feel': feel,
        if (mistakes.isNotEmpty) 'mistakes': mistakes,
        if (nuances.isNotEmpty) 'nuances': nuances,
        if (selfCheck.isNotEmpty) 'self_check': selfCheck,
        if (safety.isNotEmpty) 'safety': safety,
        if (variants.isNotEmpty) 'variants': variants,
        if (related.isNotEmpty) 'related': related,
        if (aliases.isNotEmpty) 'aliases': aliases,
        if (tokens.isNotEmpty) 'tokens': tokens,
        if (clips.isNotEmpty) 'clips': clips,
      };
}
