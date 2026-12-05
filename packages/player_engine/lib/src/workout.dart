/// Workout schema v1 models. See specs/001-workout-player/contracts/workout.schema.json.
library;

enum Level { beginner, intermediate, advanced }

enum SegmentKind { prep, work, rest }

enum Equipment { shadow, bag, pads, rope, none }

enum CueMode { voice, beeps, silent }

Map<String, dynamic> _object(Object? json, Set<String> allowed) {
  final map = json as Map<String, dynamic>;
  final unknown = map.keys.where((k) => !allowed.contains(k));
  if (unknown.isNotEmpty) throw FormatException('unknown field "${unknown.first}"');
  return map;
}

List<String> _strings(Object? json) => [...?(json as List<dynamic>?)?.cast<String>()];

(num, num)? _range(Object? json) {
  if (json == null) return null;
  final list = json as List<dynamic>;
  return (list[0] as num, list[1] as num);
}

class Workout {
  Workout({
    required this.id,
    required this.title,
    required this.level,
    required this.blocks,
    this.styleTags = const [],
    this.equipment = const [],
    this.tips = const [],
    this.selfRatingCriteria = const [],
  });

  factory Workout.fromJson(Map<String, dynamic> json) {
    final m = _object(json, const {
      'version', 'id', 'title', 'level', 'style_tags', 'equipment', 'tips',
      'self_rating_criteria', 'blocks',
    });
    if (m['version'] != 1) throw const FormatException('unsupported version');
    final blocks = [
      for (final b in m['blocks'] as List<dynamic>) Block.fromJson(b as Map<String, dynamic>),
    ];
    final equipment = m['equipment'] == null
        ? {
            for (final b in blocks)
              for (final s in b.segments) ?s.equipment,
          }.toList()
        : _strings(m['equipment']).map(Equipment.values.byName).toList();
    return Workout(
      id: m['id'] as String,
      title: m['title'] as String,
      level: Level.values.byName(m['level'] as String),
      styleTags: _strings(m['style_tags']),
      equipment: equipment,
      tips: _strings(m['tips']),
      selfRatingCriteria: _strings(m['self_rating_criteria']),
      blocks: blocks,
    );
  }

  final String id;
  final String title;
  final Level level;
  final List<String> styleTags;
  final List<Equipment> equipment;
  final List<String> tips;
  final List<String> selfRatingCriteria;
  final List<Block> blocks;

  Map<String, dynamic> toJson() => {
        'version': 1,
        'id': id,
        'title': title,
        'level': level.name,
        'style_tags': styleTags,
        'equipment': [for (final e in equipment) e.name],
        'tips': tips,
        'self_rating_criteria': selfRatingCriteria,
        'blocks': [for (final b in blocks) b.toJson()],
      };
}

class Block {
  Block({required this.title, required this.segments, this.repeat = 1, this.restBetweenS});

  factory Block.fromJson(Map<String, dynamic> json) {
    final m = _object(json, const {'title', 'repeat', 'rest_between_s', 'segments'});
    return Block(
      title: m['title'] as String,
      repeat: m['repeat'] as int? ?? 1,
      restBetweenS: m['rest_between_s'] as int?,
      segments: [
        for (final s in m['segments'] as List<dynamic>) Segment.fromJson(s as Map<String, dynamic>),
      ],
    );
  }

  final String title;
  final int repeat;
  final int? restBetweenS;
  final List<Segment> segments;

  Map<String, dynamic> toJson() => {
        'title': title,
        'repeat': repeat,
        'rest_between_s': ?restBetweenS,
        'segments': [for (final s in segments) s.toJson()],
      };
}

/// What to do in a work segment. Exactly one of the three fields is set.
class Drill {
  Drill({this.punches, this.combos, this.exercise});

  factory Drill.fromJson(Map<String, dynamic> json) {
    final m = _object(json, const {'punches', 'combos', 'exercise'});
    return Drill(
      punches: m['punches'] == null ? null : _strings(m['punches']),
      combos: m['combos'] == null ? null : _strings(m['combos']),
      exercise: m['exercise'] as String?,
    );
  }

  final List<String>? punches;
  final List<String>? combos;
  final String? exercise;

  Map<String, dynamic> toJson() =>
      {'punches': ?punches, 'combos': ?combos, 'exercise': ?exercise};
}

class CuePool {
  CuePool({this.combos = const [], this.directions = const [], this.rhythm = const []});

  factory CuePool.fromJson(Map<String, dynamic> json) {
    final m = _object(json, const {'combos', 'directions', 'rhythm'});
    return CuePool(
      combos: _strings(m['combos']),
      directions: _strings(m['directions']),
      rhythm: _strings(m['rhythm']),
    );
  }

  final List<String> combos;
  final List<String> directions;
  final List<String> rhythm;

  Map<String, dynamic> toJson() => {'combos': combos, 'directions': directions, 'rhythm': rhythm};
}

class ScriptedCue {
  ScriptedCue(this.atS, this.say);

  factory ScriptedCue.fromJson(Map<String, dynamic> json) {
    final m = _object(json, const {'at_s', 'say'});
    return ScriptedCue(m['at_s'] as int, m['say'] as String);
  }

  final int atS;
  final String say;

  Map<String, dynamic> toJson() => {'at_s': atS, 'say': say};
}

class Segment {
  Segment({
    required this.kind,
    required this.durationS,
    this.equipment,
    this.drill,
    this.cues = CueMode.beeps,
    this.cueEveryS,
    this.cueScript = const [],
    this.cuePool,
    this.partner = false,
    this.intensity,
    this.note,
    this.warningS = 10,
  });

  factory Segment.fromJson(Map<String, dynamic> json) {
    final m = _object(json, const {
      'kind', 'duration_s', 'equipment', 'drill', 'cues', 'cue_every_s', 'cue_script',
      'cue_pool', 'partner', 'intensity', 'note', 'warning_s',
    });
    final every = _range(m['cue_every_s']);
    return Segment(
      kind: SegmentKind.values.byName(m['kind'] as String),
      durationS: m['duration_s'] as int,
      equipment: m['equipment'] == null ? null : Equipment.values.byName(m['equipment'] as String),
      drill: m['drill'] == null ? null : Drill.fromJson(m['drill'] as Map<String, dynamic>),
      cues: CueMode.values.byName(m['cues'] as String? ?? 'beeps'),
      cueEveryS: every == null ? null : (every.$1.toInt(), every.$2.toInt()),
      cueScript: [
        for (final c in m['cue_script'] as List<dynamic>? ?? const [])
          ScriptedCue.fromJson(c as Map<String, dynamic>),
      ],
      cuePool: m['cue_pool'] == null ? null : CuePool.fromJson(m['cue_pool'] as Map<String, dynamic>),
      partner: m['partner'] as bool? ?? false,
      intensity: _range(m['intensity']),
      note: m['note'] as String?,
      warningS: m['warning_s'] as int? ?? 10,
    );
  }

  final SegmentKind kind;
  final int durationS;
  final Equipment? equipment;
  final Drill? drill;
  final CueMode cues;
  final (int, int)? cueEveryS;
  final List<ScriptedCue> cueScript;
  final CuePool? cuePool;
  final bool partner;
  final (num, num)? intensity;
  final String? note;
  final int warningS;

  Map<String, dynamic> toJson() => {
        'kind': kind.name,
        'duration_s': durationS,
        'equipment': ?equipment?.name,
        'drill': ?drill?.toJson(),
        'cues': cues.name,
        if (cueEveryS case (final min, final max)) 'cue_every_s': [min, max],
        if (cueScript.isNotEmpty) 'cue_script': [for (final c in cueScript) c.toJson()],
        'cue_pool': ?cuePool?.toJson(),
        'partner': partner,
        if (intensity case (final min, final max)) 'intensity': [min, max],
        'note': ?note,
        if (warningS != 10) 'warning_s': warningS,
      };
}
