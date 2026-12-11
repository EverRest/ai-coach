import 'package:ai_coach/program_store.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('loads every bundled program', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final programs = await loadPrograms(rootBundle);
    expect(programs.map((p) => p.id), ['angles', 'distance', 'pressure']);
    expect(programs.map((p) => p.weeks.length), [4, 4, 4]);
  });
}
