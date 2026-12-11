import 'package:movement_library/movement_library.dart';
import 'package:player_engine/player_engine.dart';
import 'package:test/test.dart';

const _vocabulary = [Token('1', 'punches', 'Jab'), Token('2', 'punches', 'Cross'), Token('pause', 'rhythm', 'Pause')];

LibraryItem _item(
  String token, {
  Category category = Category.punches,
  String summary = 'Turn the {rear} hip, keep the {lead} hand up.',
  List<String> steps = const ['x'],
  List<String> mistakes = const ['a', 'b'],
  List<String> variants = const [],
  List<String> related = const [],
  List<String> tokens = const [],
  Map<String, String> clips = const {},
}) => LibraryItem(
  token: token,
  category: category,
  name: 'n',
  summary: summary,
  steps: steps,
  mistakes: mistakes,
  variants: variants,
  related: related,
  tokens: tokens,
  clips: clips,
);

/// A clean library plus [extra]; an extra item replaces the clean one with the same token.
List<String> _check(List<LibraryItem> extra, {bool Function(String)? clipExists}) {
  final items = {
    for (final i in [_item('1'), _item('2'), ...extra]) i.token: i,
  };
  return [
    for (final p in check(Library([...items.values]), _vocabulary, clipExists ?? (_) => true))
      '${p.token}: ${p.message}',
  ];
}

void main() {
  test('a clean library has no problems; rhythm tokens need no item', () {
    final combo = _item('1-2', category: Category.combinations, mistakes: [], tokens: ['1', '2']);
    expect(
      _check([
        _item('1', variants: ['2'], related: ['1-2']),
        combo,
      ]),
      isEmpty,
    );
  });

  test('a vocabulary token with no item', () {
    final problems = check(Library([_item('1')]), _vocabulary, (_) => true);
    expect(problems.map((p) => '${p.token}: ${p.message}'), ['2: no item for this vocabulary token']);
  });

  test('an item token that is not in the vocabulary; combinations are exempt', () {
    expect(_check([_item('nope')]), ['nope: unknown token']);
    expect(_check([_item('1-2', category: Category.combinations)]), isEmpty);
  });

  test('fewer than 2 mistakes', () {
    expect(
      _check([
        _item('1', mistakes: ['a']),
      ]),
      ['1: needs at least 2 mistakes, has 1'],
    );
  });

  test('no steps', () {
    expect(_check([_item('1', steps: [])]), ['1: needs at least 1 step']);
  });

  test('unknown variant or related', () {
    expect(
      _check([
        _item('1', variants: ['x']),
      ]),
      ['1: unknown variant "x"'],
    );
    expect(
      _check([
        _item('1', related: ['1-9']),
      ]),
      ['1: unknown related combination "1-9"'],
    );
    expect(
      _check([
        _item('1', related: ['2']),
      ]),
      ['1: unknown related combination "2"'],
    );
  });

  test('unknown token in a combination', () {
    final combo = _item('1-x', category: Category.combinations, tokens: ['1', 'x']);
    expect(_check([combo]), ['1-x: unknown token "x" in the combination']);
  });

  test('a missing clip file', () {
    final jab = _item('1', clips: {'front': 'assets/clips/1_front.mp4', 'side': 'assets/clips/1_side.mp4'});
    expect(_check([jab], clipExists: (p) => p.contains('front')), ['1: missing clip assets/clips/1_side.mp4']);
  });

  test('a placeholder other than {lead} and {rear}', () {
    expect(_check([_item('1', summary: '{Lead} hand')]), ['1: bad placeholder "{Lead}"']);
    expect(
      _check([
        _item('1', steps: ['{lead hand']),
      ]),
      ['1: bad placeholder "{lead hand"'],
    );
    expect(
      _check([
        _item('1', mistakes: ['a', 'rear} hand']),
      ]),
      ['1: bad placeholder "}"'],
    );
  });
}
