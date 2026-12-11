import 'package:ai_coach/format.dart';
import 'package:flutter_test/flutter_test.dart';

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
}
