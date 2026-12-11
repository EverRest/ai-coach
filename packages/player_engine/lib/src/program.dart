/// A multi-week program with embedded workouts (feature 003, data-model.md).
library;

import 'validate.dart';
import 'workout.dart';

class Week {
  const Week({required this.focus, required this.days, this.criteria = const []});

  final String focus;
  final List<String> criteria;

  /// Monday to Sunday: a workout id, or null for rest.
  final List<String?> days;
}

class Program {
  const Program({
    required this.id,
    required this.title,
    required this.author,
    required this.description,
    required this.level,
    required this.goal,
    required this.workouts,
    required this.weeks,
    this.styleTags = const [],
    this.equipment = const [],
  });

  /// Only for JSON that [validateProgram] accepts.
  factory Program.fromJson(Map<String, dynamic> m) => Program(
        id: m['id'] as String,
        title: m['title'] as String,
        author: m['author'] as String,
        description: m['description'] as String,
        level: Level.values.byName(m['level'] as String),
        goal: m['goal'] as String,
        styleTags: [for (final t in m['style_tags'] as List<dynamic>? ?? const []) t as String],
        equipment: [
          for (final e in m['equipment'] as List<dynamic>? ?? const []) Equipment.values.byName(e as String),
        ],
        workouts: {
          for (final e in (m['workouts'] as Map<String, dynamic>).entries)
            e.key: Workout.fromJson(e.value as Map<String, dynamic>),
        },
        weeks: [
          for (final w in (m['weeks'] as List<dynamic>).cast<Map<String, dynamic>>())
            Week(
              focus: w['focus'] as String,
              criteria: [for (final c in w['criteria'] as List<dynamic>? ?? const []) c as String],
              days: [for (final d in w['days'] as List<dynamic>) d as String?],
            ),
        ],
      );

  final String id;
  final String title;
  final String author;
  final String description;
  final Level level;
  final String goal;
  final List<String> styleTags;
  final List<Equipment> equipment;
  final Map<String, Workout> workouts;
  final List<Week> weeks;
}

const _authors = ['editorial', 'user', 'import', 'ai'];

/// Never throws on bad input.
ValidationResult validateProgram(Object? json) {
  final r = ValidationResult();
  void error(String path, String message) => r.errors.add(Issue(path, message));
  void unknown(Map<String, dynamic> m, String path, Set<String> allowed) {
    for (final k in m.keys.where((k) => !allowed.contains(k))) {
      error('$path$k', 'unknown field');
    }
  }

  bool text(Object? v) => v is String && v.isNotEmpty;

  if (json is! Map<String, dynamic>) {
    error('', 'must be an object');
    return r;
  }
  const required = ['version', 'id', 'title', 'author', 'description', 'level', 'goal', 'workouts', 'weeks'];
  unknown(json, '', {...required, 'style_tags', 'equipment'});
  for (final k in required) {
    if (json[k] == null) error(k, 'is required');
  }
  if (json['version'] != null && json['version'] != 1) error('version', 'must be 1');
  for (final k in ['id', 'title', 'description', 'goal']) {
    if (json[k] != null && !text(json[k])) error(k, 'must be text');
  }
  if (json['author'] != null && !_authors.contains(json['author'])) {
    error('author', 'must be one of ${_authors.join(', ')}');
  }
  if (json['level'] != null && !Level.values.any((l) => l.name == json['level'])) {
    error('level', 'must be one of ${Level.values.map((l) => l.name).join(', ')}');
  }
  final tags = json['style_tags'];
  if (tags != null && (tags is! List<dynamic> || !tags.every(text))) error('style_tags', 'must be a list of text');
  final equipment = json['equipment'];
  if (equipment != null &&
      (equipment is! List<dynamic> || !equipment.every((e) => Equipment.values.any((v) => v.name == e)))) {
    error('equipment', 'must be a list of equipment names');
  }

  final workouts = json['workouts'];
  if (workouts is Map<String, dynamic>) {
    for (final e in workouts.entries) {
      for (final issue in validate(e.value).errors) {
        error('workouts.${e.key}.${issue.path}', issue.message);
      }
      final w = e.value;
      if (w is Map && w['id'] != e.key) error('workouts.${e.key}.id', 'must equal the map key');
    }
  } else if (workouts != null) {
    error('workouts', 'must be an object');
  }

  final weeks = json['weeks'];
  if (weeks == null) return r;
  if (weeks is! List<dynamic> || weeks.isEmpty || weeks.length > 16) {
    error('weeks', 'needs 1 to 16 weeks');
    return r;
  }
  for (final (i, week) in weeks.indexed) {
    final path = 'weeks[$i]';
    if (week is! Map<String, dynamic>) {
      error(path, 'must be an object');
      continue;
    }
    unknown(week, '$path.', {'focus', 'criteria', 'days'});
    if (!text(week['focus'])) error('$path.focus', 'is required');
    final criteria = week['criteria'];
    if (criteria != null && (criteria is! List<dynamic> || !criteria.every(text))) {
      error('$path.criteria', 'must be a list of text');
    }
    final days = week['days'];
    if (days is! List<dynamic> || days.length != 7) {
      error('$path.days', 'needs exactly 7 days');
      continue;
    }
    if (days.every((d) => d == null)) error('$path.days', 'needs at least one workout');
    for (final (d, id) in days.indexed) {
      if (id != null && !(workouts is Map && workouts.containsKey(id))) {
        error('$path.days[$d]', 'unknown workout "$id"');
      }
    }
  }
  return r;
}
