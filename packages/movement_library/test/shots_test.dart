import 'package:movement_library/movement_library.dart';
import 'package:test/test.dart';

LibraryItem _item(String token, [Map<String, String> clips = const {}]) => LibraryItem(
  token: token,
  category: Category.punches,
  name: 'name $token',
  summary: 's',
  steps: ['x'],
  clips: clips,
);

void main() {
  test('lists each item with the angles it still needs', () {
    final shots = shotList(
      Library([
        _item('1'),
        _item('2', {'front': 'f'}),
        _item('3', {'front': 'f', 'side': 's'}),
      ]),
    );
    expect(shots.map((s) => (s.token, s.name, s.angles.join(','), s.lengthS)), [
      ('1', 'name 1', 'front,side', '5-10'),
      ('2', 'name 2', 'side', '5-10'),
    ]);
  });
}
