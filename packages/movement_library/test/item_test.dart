import 'package:movement_library/movement_library.dart';
import 'package:test/test.dart';

Map<String, dynamic> _min() => {
      'token': '1',
      'category': 'punches',
      'name': 'Jab',
      'summary': 'Straight lead punch.',
      'steps': ['Extend the {lead} hand.'],
    };

void main() {
  test('reads the required fields and defaults the optional ones', () {
    final item = LibraryItem.fromJson(_min());
    expect(item.token, '1');
    expect(item.category, Category.punches);
    expect(item.mistakes, isEmpty);
    expect(item.clips, isEmpty);
  });

  test('reads clips and optional lists', () {
    final item = LibraryItem.fromJson({
      ..._min(),
      'mistakes': ['a', 'b'],
      'aliases': ['straight'],
      'clips': {'front': 'clips/1/front.mp4'},
    });
    expect(item.mistakes, ['a', 'b']);
    expect(item.aliases, ['straight']);
    expect(item.clips, {'front': 'clips/1/front.mp4'});
  });

  test('rejects unknown fields, unknown categories and empty steps', () {
    expect(() => LibraryItem.fromJson({..._min(), 'extra': 1}), throwsFormatException);
    expect(() => LibraryItem.fromJson({..._min(), 'category': 'nope'}), throwsFormatException);
    expect(() => LibraryItem.fromJson({..._min(), 'steps': []}), throwsFormatException);
  });

  test('a list entry that is not text is a FormatException naming the item', () {
    final bad = {..._min(), 'steps': [{'Choose a direction': 'back'}]};
    expect(() => LibraryItem.fromJson(bad), throwsA(isA<FormatException>().having((e) => e.message, 'message', contains('"1"'))));
  });

  test('rejects a missing required field', () {
    for (final k in ['token', 'category', 'name', 'summary', 'steps']) {
      expect(() => LibraryItem.fromJson({..._min()}..remove(k)), throwsFormatException, reason: k);
    }
  });

  test('toJson round-trips', () {
    final json = {..._min(), 'feel': ['x'], 'clips': {'side': 's.mp4'}};
    expect(LibraryItem.fromJson(json).toJson(), json);
  });
}
