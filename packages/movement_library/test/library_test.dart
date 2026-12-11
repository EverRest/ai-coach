import 'package:movement_library/movement_library.dart';
import 'package:test/test.dart';

Map<String, dynamic> _item(String token, String category) => {
      'token': token,
      'category': category,
      'name': 'N$token',
      'summary': 's',
      'steps': ['x'],
    };

void main() {
  final json = {
    'version': 1,
    'locale': 'en',
    'items': [_item('1', 'punches'), _item('2', 'punches'), _item('duck', 'defense')],
  };

  test('indexes by token and category', () {
    final lib = Library.fromJson(json);
    expect(lib.byToken('2')?.name, 'N2');
    expect(lib.byToken('zzz'), isNull);
    expect(lib.byCategory(Category.punches).map((i) => i.token), ['1', '2']);
    expect(lib.byCategory(Category.feints), isEmpty);
  });

  test('rejects a duplicate token and a wrong version', () {
    final dup = {...json, 'items': [_item('1', 'punches'), _item('1', 'defense')]};
    expect(() => Library.fromJson(dup), throwsFormatException);
    expect(() => Library.fromJson({...json, 'version': 2}), throwsFormatException);
  });

  group('search', () {
    final lib = Library.fromJson({
      'version': 1,
      'locale': 'en',
      'items': [
        {..._item('slip_lead', 'defense'), 'name': 'Slip to lead side', 'aliases': ['slip left']},
        {..._item('duck', 'defense'), 'name': 'Duck', 'aliases': ['slip under']},
        {..._item('1', 'punches'), 'name': 'Jab'},
      ],
    });

    test('matches name and aliases, ignoring case', () {
      expect(lib.search('SLIP').map((i) => i.token), ['slip_lead', 'duck']);
      expect(lib.search('jab').map((i) => i.token), ['1']);
    });

    test('a blank or unmatched query gives nothing', () {
      expect(lib.search(''), isEmpty);
      expect(lib.search('  '), isEmpty);
      expect(lib.search('zzz'), isEmpty);
    });
  });
}
