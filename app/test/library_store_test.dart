import 'package:ai_coach/library_store.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

class _Bundle extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) => throw UnimplementedError();

  @override
  Future<String> loadString(String key, {bool cache = true}) async => '''
{"version":1,"locale":"en","items":[
 {"token":"1","category":"punches","name":"Jab","summary":"s","steps":["x"]}]}''';
}

void main() {
  test('loads the library from the asset bundle', () async {
    final lib = await loadLibrary(_Bundle());
    expect(lib.byToken('1')?.name, 'Jab');
  });

  test('the bundled library.json is valid', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    expect((await loadLibrary(rootBundle)).items, isNotNull);
  });
}
