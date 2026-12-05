/// Movement vocabulary. Source: docs/seed/tokens.yaml.
library;

class Token {
  const Token(this.id, this.category, this.name, [this.say]);

  final String id;
  final String category;
  final String name;

  /// Spoken phrase; may hold {lead} / {rear}.
  final String? say;
}

const tokens = <Token>[
  Token('orthodox', 'stance', 'Orthodox stance'),
  Token('southpaw', 'stance', 'Southpaw stance'),
  Token('high_guard', 'stance', 'High guard', 'guard up'),
  Token('long_guard', 'stance', 'Long guard'),
  Token('shell', 'stance', 'Shoulder shell'),
  Token('1', 'punches', 'Jab', 'jab'),
  Token('2', 'punches', 'Cross', 'cross'),
  Token('3', 'punches', 'Lead hook', '{lead} hook'),
  Token('4', 'punches', 'Rear hook', '{rear} hook'),
  Token('5', 'punches', 'Lead uppercut', '{lead} uppercut'),
  Token('6', 'punches', 'Rear uppercut', '{rear} uppercut'),
  Token('double_jab', 'punches', 'Double jab', 'double jab'),
  Token('step_jab', 'punches', 'Step jab', 'step jab'),
  Token('power_jab', 'punches', 'Power jab', 'power jab'),
  Token('overhand', 'punches', 'Overhand', 'overhand'),
  Token('shovel_hook', 'punches', 'Shovel hook', 'shovel hook'),
  Token('check_hook', 'punches', 'Check hook', 'check hook'),
  Token('slip_lead', 'defense', 'Slip to lead side', 'slip {lead}'),
  Token('slip_rear', 'defense', 'Slip to rear side', 'slip {rear}'),
  Token('duck', 'defense', 'Duck', 'duck'),
  Token('roll_lead', 'defense', 'Roll under to lead side', 'roll {lead}'),
  Token('roll_rear', 'defense', 'Roll under to rear side', 'roll {rear}'),
  Token('pull', 'defense', 'Pull back', 'pull'),
  Token('lean', 'defense', 'Lean to side', 'lean'),
  Token('parry_lead', 'defense', 'Lead-hand parry', 'parry'),
  Token('parry_rear', 'defense', 'Rear-hand parry', 'parry'),
  Token('catch', 'defense', 'Catch', 'catch'),
  Token('block_high', 'defense', 'High block', 'block'),
  Token('block_body', 'defense', 'Body block', 'block body'),
  Token('shoulder_roll', 'defense', 'Shoulder roll', 'shoulder roll'),
  Token('step_fwd', 'footwork', 'Step forward', 'step in'),
  Token('step_back', 'footwork', 'Step back', 'step back'),
  Token('step_lead_side', 'footwork', 'Step to lead side', 'step {lead}'),
  Token('step_rear_side', 'footwork', 'Step to rear side', 'step {rear}'),
  Token('double_step', 'footwork', 'Double step', 'double step'),
  Token('push_step', 'footwork', 'Push step', 'push step'),
  Token('drop_step', 'footwork', 'Drop step', 'drop step'),
  Token('circle_lead', 'footwork', 'Circle to lead side', 'circle {lead}'),
  Token('circle_rear', 'footwork', 'Circle to rear side', 'circle {rear}'),
  Token('l_step', 'footwork', 'L-step', 'L step'),
  Token('outside_step', 'footwork', 'Step outside lead foot', 'outside'),
  Token('angle_out', 'footwork', 'Diagonal exit', 'angle out'),
  Token('exit', 'footwork', 'Exit (any direction)', 'exit'),
  Token('pivot_lead_45', 'pivots_shifts', 'Lead-foot pivot 45°', 'pivot'),
  Token('pivot_lead_90', 'pivots_shifts', 'Lead-foot pivot 90°', 'big pivot'),
  Token('pivot_rear', 'pivots_shifts', 'Rear-foot pivot', 'rear pivot'),
  Token('weight_shift_fwd', 'pivots_shifts', 'Weight shift forward', 'shift forward'),
  Token('weight_shift_back', 'pivots_shifts', 'Weight shift back', 'shift back'),
  Token('pendulum', 'pivots_shifts', 'Pendulum shift', 'pendulum'),
  Token('pos_shift', 'pivots_shifts', 'Positional shift', 'shift'),
  Token('switch', 'pivots_shifts', 'Stance switch', 'switch'),
  Token('step_through', 'pivots_shifts', 'Step-through shift', 'step through'),
  Token('feint_jab', 'feints', 'Jab feint', 'feint'),
  Token('feint_shoulder', 'feints', 'Shoulder feint', 'shoulder feint'),
  Token('feint_hip', 'feints', 'Hip feint', 'hip feint'),
  Token('feint_foot', 'feints', 'Foot stomp feint', 'stomp'),
  Token('feint_level', 'feints', 'Level-change feint', 'level feint'),
  Token('pause', 'rhythm', 'Pause', 'pause'),
  Token('burst', 'rhythm', 'Burst', 'burst'),
  Token('tempo_change', 'rhythm', 'Tempo change', 'change tempo'),
  Token('left', 'rhythm', 'Left', 'left'),
  Token('right', 'rhythm', 'Right', 'right'),
];

final _byId = {for (final t in tokens) t.id: t};
final _body = RegExp(r'^[1-6]b$');

/// The token for [id], including the body variants `1b`–`6b`. Null if unknown.
Token? findToken(String id) =>
    _body.hasMatch(id) ? _byId[id.substring(0, 1)] : _byId[id];
