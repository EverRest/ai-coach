/// Spoken and on-screen text for tokens and combinations.
library;

import 'settings_types.dart';
import 'vocabulary.dart';

const _bodySuffix = ' to the body';

bool _toBody(String id, Token token) => id != token.id;

/// Replaces `{lead}` and `{rear}` with left or right for [stance].
String resolveSides(String text, Stance stance) {
  final orthodox = stance == Stance.orthodox;
  return text
      .replaceAll('{lead}', orthodox ? 'left' : 'right')
      .replaceAll('{rear}', orthodox ? 'right' : 'left');
}

/// Null if the token is unknown or has no spoken phrase.
String? speakToken(String id, Stance stance) {
  final token = findToken(id);
  final say = token?.say;
  if (token == null || say == null) return null;
  final text = resolveSides(say, stance);
  return _toBody(id, token) ? '$text$_bodySuffix' : text;
}

/// The known tokens of [combo], joined by commas. Null if none can be said.
String? speakCombo(String combo, Stance stance) {
  final words = [for (final id in combo.split('-')) ?speakToken(id, stance)];
  return words.isEmpty ? null : words.join(', ');
}

/// Screen label; an unknown token shows as its id.
String tokenLabel(String id) {
  final token = findToken(id);
  if (token == null) return id;
  return _toBody(id, token) ? '${token.name}$_bodySuffix' : token.name;
}
