import 'package:ai_coach/l10n/app_localizations_en.dart';
import 'package:ai_coach/screens/editor_labels.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:player_engine/player_engine.dart';

void main() {
  final l = AppLocalizationsEn();

  test('every segment kind, cue mode and token category has a name from the ARB file', () {
    expect([for (final k in SegmentKind.values) kindName(l, k)], ['Get ready', 'Work', 'Rest']);
    expect([for (final m in CueMode.values) cueModeName(l, m)], ['Voice', 'Beeps', 'Silent']);
    for (final c in {for (final t in tokens) t.category}) {
      expect(tokenCategoryName(l, c), isNot(c), reason: c);
    }
  });
}
