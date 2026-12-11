import 'dart:convert';
import 'dart:io';

import 'package:ai_coach/import_client.dart';
import 'package:flutter_test/flutter_test.dart';

const _workout = {
  'version': 1,
  'id': 'w',
  'title': 'Bag',
  'level': 'beginner',
  'blocks': [
    {
      'title': 'R',
      'segments': [
        {'kind': 'work', 'duration_s': 60},
      ],
    },
  ],
};

void main() {
  late HttpServer server;
  late String url;
  var status = 200;
  Object reply = {};
  String? auth;
  Object? sent;

  setUp(() async {
    server = await HttpServer.bind(InternetAddress.loopbackIPv4, 0);
    url = 'http://127.0.0.1:${server.port}/';
    server.listen((request) async {
      auth = request.headers.value('authorization');
      sent = jsonDecode(await utf8.decoder.bind(request).join());
      request.response
        ..statusCode = status
        ..write(reply is String ? reply : jsonEncode(reply));
      await request.response.close();
    });
    status = 200;
    reply = {
      'workouts': [_workout],
      'warnings': [
        {
          'type': 'default',
          'workout': 0,
          'path': 'blocks[0]',
          'message': 'Set 3 min',
          'options': ['2 min'],
        },
      ],
    };
  });
  tearDown(() => server.close(force: true));

  Future<String> code(Future<Object?> call) async {
    try {
      await call;
      return 'ok';
    } on ImportError catch (e) {
      return e.code;
    }
  }

  test('sends the token and reads drafts and warnings', () async {
    final result = await importWorkouts(url, 'secret', {'text': 'bag'});
    expect(auth, 'Bearer secret');
    expect(sent, {'text': 'bag'});
    expect(result.workouts.single['title'], 'Bag');
    expect(result.warnings.single.message, 'Set 3 min');
    expect(result.warnings.single.options, ['2 min']);
  });

  test('an error status gives the code of the server', () async {
    status = 422;
    reply = {'code': 'no_workout', 'message': 'x'};
    expect(await code(importWorkouts(url, 's', {'text': 'a'})), 'no_workout');
    status = 413;
    reply = 'too large';
    expect(await code(importWorkouts(url, 's', {'text': 'a'})), 'too_large');
  });

  test('an invalid draft never reaches the app', () async {
    reply = {
      'workouts': [
        {'version': 1},
      ],
      'warnings': <Object>[],
    };
    expect(await code(importWorkouts(url, 's', {'text': 'a'})), 'invalid_result');
  });

  test('no clear text outside this device', () async {
    expect(await code(importWorkouts('http://192.168.1.5:8000', 's', {'text': 'a'})), 'bad_url');
    expect(await code(importWorkouts('', 's', {'text': 'a'})), 'bad_url');
  });

  test('a server that is down is a network error', () async {
    await server.close(force: true);
    expect(await code(importWorkouts(url, 's', {'text': 'a'})), 'network');
  });
}
