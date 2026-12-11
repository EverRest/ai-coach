/// What the player controller needs from the platform: sound, voice and the lock screen.
/// The real implementation is in audio.dart and background.dart.
library;

enum Signal { work, rest, warning, finish }

class PlayerStatus {
  const PlayerStatus({required this.title, required this.playing, required this.durationMs, required this.positionMs});

  final String title;
  final bool playing;
  final int durationMs;
  final int positionMs;
}

/// Calls run in the order they are made. None of them may block the timer.
abstract interface class PlayerOutput {
  /// Emits when the system takes the audio, for example for a phone call (FR-022).
  Stream<void> get interruptions;

  /// Prepare the audio session, the voice and the background service.
  Future<void> start();

  Future<void> signal(Signal signal);

  /// Speak over other audio. Other audio goes down in volume for the phrase only.
  Future<void> speak(String text);

  void status(PlayerStatus status);

  /// Complete after queued sounds end. Release the session and the service.
  Future<void> end();
}
