/// Talks to the import server (specs/004 contracts/import-api.yaml).
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:player_engine/player_engine.dart';

class ImportWarning {
  const ImportWarning(this.workout, this.message, this.options);

  /// Index of the draft.
  final int workout;
  final String message;
  final List<String> options;
}

class ImportResult {
  const ImportResult(this.workouts, this.warnings);

  final List<Map<String, dynamic>> workouts;
  final List<ImportWarning> warnings;
}

/// [code] is a code of the contract, or `network` or `bad_url`.
class ImportError implements Exception {
  const ImportError(this.code);

  final String code;

  @override
  String toString() => 'ImportError($code)';
}

/// The token and the photos must not travel as clear text (FR-016). Plain HTTP is for this device only.
Uri _endpoint(String serverUrl) {
  final base = Uri.tryParse(serverUrl.trim());
  final local = base?.host == '127.0.0.1' || base?.host == 'localhost';
  if (base == null || base.host.isEmpty || !(base.scheme == 'https' || (base.scheme == 'http' && local))) {
    throw const ImportError('bad_url');
  }
  return base.replace(path: '${base.path.replaceAll(RegExp(r'/+$'), '')}/api/v1/import');
}

Future<ImportResult> importWorkouts(String serverUrl, String token, Map<String, dynamic> body) async {
  final url = _endpoint(serverUrl);
  final client = HttpClient()..connectionTimeout = const Duration(seconds: 10);
  try {
    Future<(int, String)> send() async {
      final request = await client.postUrl(url);
      request.followRedirects = false;
      request.headers
        ..contentType = ContentType.json
        ..set(HttpHeaders.authorizationHeader, 'Bearer $token');
      request.add(utf8.encode(jsonEncode(body)));
      final response = await request.close();
      return (response.statusCode, await utf8.decoder.bind(response).join());
    }

    // The server may ask Claude twice.
    final (status, text) = await send().timeout(const Duration(seconds: 180));
    if (status != 200) throw ImportError(_code(status, text));
    return _parse(text);
  } on IOException {
    throw const ImportError('network');
  } on TimeoutException {
    throw const ImportError('network');
  } finally {
    client.close(force: true);
  }
}

String _code(int status, String text) {
  if (status == 401) return 'unauthorized';
  if (status == 413) return 'too_large';
  try {
    return (jsonDecode(text) as Map<String, dynamic>)['code'] as String;
  } catch (_) {
    return 'network';
  }
}

ImportResult _parse(String text) {
  try {
    final m = jsonDecode(text) as Map<String, dynamic>;
    final workouts = (m['workouts'] as List<dynamic>).cast<Map<String, dynamic>>().toList();
    // Check again here: no invalid workout may reach the database (SC-003).
    if (workouts.isEmpty || !workouts.every((w) => validate(w).isValid)) throw const ImportError('invalid_result');
    return ImportResult(workouts, [
      for (final w in (m['warnings'] as List<dynamic>).cast<Map<String, dynamic>>())
        ImportWarning(w['workout'] as int, w['message'] as String, [
          ...?(w['options'] as List<dynamic>?)?.cast<String>(),
        ]),
    ]);
  } on ImportError {
    rethrow;
  } catch (_) {
    // Broken JSON or a wrong type from the server.
    throw const ImportError('invalid_result');
  }
}
