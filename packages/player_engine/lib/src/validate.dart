/// Schema and cross-field rules on the raw JSON. Never throws on bad input.
library;

import 'vocabulary.dart';
import 'workout.dart';

class Issue {
  const Issue(this.path, this.message);

  final String path;
  final String message;

  @override
  String toString() => '$path: $message';
}

class ValidationResult {
  final errors = <Issue>[];
  final warnings = <Issue>[];

  bool get isValid => errors.isEmpty;
}

ValidationResult validate(Object? json) {
  final r = ValidationResult();
  _Validator(r).workout(json);
  return r;
}

final _token = RegExp(r'^[a-z0-9_]+$');
final _combo = RegExp(r'^[a-z0-9_]+(-[a-z0-9_]+)*$');

class _Validator {
  _Validator(this.r);

  final ValidationResult r;

  void error(String path, String message) => r.errors.add(Issue(path, message));

  String _join(String path, String key) => path.isEmpty ? key : '$path.$key';

  Map<String, dynamic>? object(Object? v, String path, Set<String> allowed, [Set<String> required = const {}]) {
    if (v is! Map<String, dynamic>) {
      error(path, 'must be an object');
      return null;
    }
    for (final k in v.keys) {
      if (!allowed.contains(k)) error(_join(path, k), 'unknown field');
    }
    for (final k in required) {
      if (v[k] == null) error(_join(path, k), 'is required');
    }
    return v;
  }

  /// Items of an optional list field, with their paths.
  Iterable<(Object?, String)> list(Map<String, dynamic> m, String path, String key, {int min = 0, int? max}) {
    final v = m[key];
    if (v == null) return const [];
    final p = _join(path, key);
    if (v is! List<dynamic>) {
      error(p, 'must be a list');
      return const [];
    }
    if (v.length < min) error(p, 'needs at least $min item(s)');
    if (max != null && v.length > max) error(p, 'has more than $max items');
    return [for (var i = 0; i < v.length; i++) (v[i], '$p[$i]')];
  }

  int? integer(Map<String, dynamic> m, String path, String key, int min, [int? max]) {
    final v = m[key];
    if (v == null) return null;
    if (v is! int || v < min || (max != null && v > max)) {
      error(_join(path, key), max == null ? 'must be an integer ≥ $min' : 'must be an integer from $min to $max');
      return null;
    }
    return v;
  }

  void string(Object? v, String path, {int max = 120}) {
    if (v == null) return;
    if (v is! String || v.isEmpty || v.length > max) error(path, 'must be text of 1 to $max characters');
  }

  void oneOf(Object? v, String path, List<Enum> values) {
    if (v == null) return;
    if (!values.any((e) => e.name == v)) {
      error(path, 'must be one of ${values.map((e) => e.name).join(', ')}');
    }
  }

  (num, num)? range(Map<String, dynamic> m, String path, String key) {
    final v = m[key];
    if (v == null) return null;
    if (v case [final num a, final num b] when a <= b) return (a, b);
    error(_join(path, key), 'must be [min, max] with min ≤ max');
    return null;
  }

  void tokenRef(Object? v, String path, {bool combo = false}) {
    if (v is! String || !(combo ? _combo : _token).hasMatch(v)) {
      error(path, combo ? 'must be tokens joined by "-"' : 'must be a token id');
      return;
    }
    for (final id in v.split('-')) {
      if (findToken(id) == null) r.warnings.add(Issue(path, 'unknown token "$id"'));
    }
  }

  void workout(Object? json) {
    final m = object(json, '', const {
      'version', 'id', 'title', 'level', 'style_tags', 'equipment', 'tips',
      'self_rating_criteria', 'blocks',
    }, const {'version', 'id', 'title', 'level', 'blocks'});
    if (m == null) return;
    if (m['version'] != null && m['version'] != 1) error('version', 'must be 1');
    string(m['id'], 'id', max: 80);
    string(m['title'], 'title');
    oneOf(m['level'], 'level', Level.values);
    for (final (v, p) in list(m, '', 'style_tags')) {
      string(v, p);
    }
    for (final (v, p) in list(m, '', 'tips')) {
      string(v, p, max: 500);
    }
    for (final (v, p) in list(m, '', 'self_rating_criteria', max: 8)) {
      string(v, p);
    }
    for (final (v, p) in list(m, '', 'equipment')) {
      oneOf(v, p, Equipment.values);
    }
    for (final (v, p) in list(m, '', 'blocks', min: 1)) {
      block(v, p);
    }
  }

  void block(Object? json, String path) {
    final m = object(json, path, const {'title', 'repeat', 'rest_between_s', 'segments'}, const {'title', 'segments'});
    if (m == null) return;
    string(m['title'], '$path.title');
    integer(m, path, 'repeat', 1, 100);
    integer(m, path, 'rest_between_s', 1, 600);
    for (final (v, p) in list(m, path, 'segments', min: 1)) {
      segment(v, p);
    }
  }

  void segment(Object? json, String path) {
    final m = object(json, path, const {
      'kind', 'duration_s', 'equipment', 'drill', 'cues', 'cue_every_s', 'cue_script',
      'cue_pool', 'partner', 'intensity', 'note', 'warning_s',
    }, const {'kind', 'duration_s'});
    if (m == null) return;
    oneOf(m['kind'], '$path.kind', SegmentKind.values);
    final duration = integer(m, path, 'duration_s', 1, 7200);
    oneOf(m['equipment'], '$path.equipment', Equipment.values);
    oneOf(m['cues'], '$path.cues', CueMode.values);
    string(m['note'], '$path.note', max: 500);
    if (m['partner'] != null && m['partner'] is! bool) error('$path.partner', 'must be true or false');

    if (m['kind'] != 'work') {
      for (final k in ['equipment', 'drill']) {
        if (m[k] != null) error('$path.$k', 'is only for work segments');
      }
    }
    if (m['drill'] != null) drill(m['drill'], '$path.drill');

    final every = range(m, path, 'cue_every_s');
    if (every != null) {
      if (every.$1 is! int || every.$2 is! int || every.$1 < 2) {
        error('$path.cue_every_s', 'must be whole seconds, at least 2');
      } else if (m['cues'] != 'voice') {
        error('$path.cue_every_s', 'needs cues = voice');
      }
    }

    var previous = 0;
    for (final (v, p) in list(m, path, 'cue_script')) {
      final c = object(v, p, const {'at_s', 'say'}, const {'at_s', 'say'});
      if (c == null) continue;
      string(c['say'], '$p.say');
      final at = integer(c, p, 'at_s', 1);
      if (at == null) continue;
      if (duration != null && at >= duration) error('$p.at_s', 'must be before the segment ends');
      if (at <= previous) error('$p.at_s', 'must be in ascending order');
      previous = at;
    }

    if (m['cue_pool'] != null) pool(m['cue_pool'], '$path.cue_pool');

    final intensity = range(m, path, 'intensity');
    if (intensity != null && (intensity.$1 < 0 || intensity.$2 > 1)) {
      error('$path.intensity', 'must be from 0 to 1');
    }

    final warning = integer(m, path, 'warning_s', 0);
    if (warning != null && warning > 0 && duration != null && warning >= duration) {
      error('$path.warning_s', 'must be shorter than the segment');
    }
  }

  void drill(Object? json, String path) {
    final m = object(json, path, const {'punches', 'combos', 'exercise'});
    if (m == null) return;
    if (m.length != 1) {
      error(path, 'needs exactly one of punches, combos, exercise');
      return;
    }
    for (final (v, p) in list(m, path, 'punches', min: 1)) {
      tokenRef(v, p);
    }
    for (final (v, p) in list(m, path, 'combos', min: 1)) {
      tokenRef(v, p, combo: true);
    }
    if (m['exercise'] != null) tokenRef(m['exercise'], '$path.exercise');
  }

  void pool(Object? json, String path) {
    final m = object(json, path, const {'combos', 'directions', 'rhythm'});
    if (m == null) return;
    for (final (v, p) in list(m, path, 'combos')) {
      tokenRef(v, p, combo: true);
    }
    for (final key in ['directions', 'rhythm']) {
      for (final (v, p) in list(m, path, key)) {
        tokenRef(v, p);
      }
    }
  }
}
