library;

import 'package:player_engine/player_engine.dart';

import 'item.dart';
import 'library.dart';

typedef Problem = ({String token, String message});

final _brace = RegExp(r'\{[^{}]*\}?|\}');

/// Content rules, research R9. Returns every broken one.
List<Problem> check(Library library, Iterable<Token> vocabulary, bool Function(String path) clipExists) {
  final problems = <Problem>[
    for (final t in vocabulary)
      if (t.category != 'rhythm' && library.byToken(t.id) == null)
        (token: t.id, message: 'no item for this vocabulary token'),
  ];
  final known = {for (final t in vocabulary) t.id};
  for (final i in library.items) {
    void add(String message) => problems.add((token: i.token, message: message));
    final combo = i.category == Category.combinations;
    if (!combo && !known.contains(i.token) && findToken(i.token) == null) add('unknown token');
    if (!combo && i.mistakes.length < 2) add('needs at least 2 mistakes, has ${i.mistakes.length}');
    if (i.steps.isEmpty) add('needs at least 1 step');
    for (final v in i.variants) {
      if (library.byToken(v) == null) add('unknown variant "$v"');
    }
    for (final r in i.related) {
      if (library.byToken(r)?.category != Category.combinations) add('unknown related combination "$r"');
    }
    for (final t in i.tokens) {
      if (!known.contains(t) && findToken(t) == null) add('unknown token "$t" in the combination');
    }
    for (final path in i.clips.values) {
      if (!clipExists(path)) add('missing clip $path');
    }
    final texts =
        [i.name, i.summary, ...i.steps, ...i.feel, ...i.mistakes, ...i.nuances] //
            .followedBy([...i.selfCheck, ...i.safety, ...i.aliases]);
    for (final text in texts) {
      for (final m in _brace.allMatches(text)) {
        if (m[0] != '{lead}' && m[0] != '{rear}') add('bad placeholder "${m[0]}"');
      }
    }
  }
  return problems;
}
