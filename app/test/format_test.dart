import 'package:ai_coach/format.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:player_engine/player_engine.dart';

void main() {
  test('a countdown rounds up to whole seconds', () {
    expect(formatClock(0), '0:00');
    expect(formatClock(1), '0:01');
    expect(formatClock(999), '0:01');
    expect(formatClock(1000), '0:01');
    expect(formatClock(1001), '0:02');
    expect(formatClock(180000), '3:00');
    expect(formatClock(59001), '1:00');
    expect(formatClock(3600000), '1:00:00');
    expect(formatClock(3661000), '1:01:01');
  });

  test('drill labels name the tokens', () {
    expect(drillLabels(Drill(punches: ['1', '3b'])), ['Jab', 'Lead hook to the body']);
    expect(drillLabels(Drill(combos: ['1-2-pivot_lead_45'])), ['Jab → Cross → Lead-foot pivot 45°']);
    expect(drillLabels(Drill(exercise: 'step_through')), ['Step-through shift']);
    expect(drillLabels(Drill(combos: ['1-moonwalk'])), ['Jab → moonwalk']);
  });
}
