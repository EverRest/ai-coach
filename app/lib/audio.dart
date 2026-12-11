/// Sound for the player: signals, voice and ducking of other audio (research R2-R4, R8).
///
/// Written from the device spike in spikes/background_audio. Not proven on a device
/// until tasks T011-T012 pass.
library;

import 'dart:async';
import 'dart:io';

import 'package:audio_session/audio_session.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:just_audio/just_audio.dart';

import 'background.dart';
import 'player_output.dart';

/// The voice follows the app language. English is the only one for now (constitution IX).
const ttsLanguage = 'en-US';

AudioSessionConfiguration _config({required bool duck}) => AudioSessionConfiguration(
  avAudioSessionCategory: AVAudioSessionCategory.playback,
  avAudioSessionCategoryOptions: duck
      ? AVAudioSessionCategoryOptions.duckOthers
      : AVAudioSessionCategoryOptions.mixWithOthers,
  androidAudioAttributes: const AndroidAudioAttributes(
    contentType: AndroidAudioContentType.speech,
    usage: AndroidAudioUsage.assistanceNavigationGuidance,
  ),
  androidAudioFocusGainType: AndroidAudioFocusGainType.gainTransientMayDuck,
  androidWillPauseWhenDucked: false,
);

/// This app owns the session and the focus, not the player plugin.
AudioPlayer _player() =>
    AudioPlayer(handleInterruptions: false, handleAudioSessionActivation: false, androidApplyAudioAttributes: false);

class AudioOutput implements PlayerOutput {
  AudioOutput(this._handler);

  final PlayerAudioHandler _handler;
  final _tts = FlutterTts();
  final _silence = _player();
  final _sounds = {for (final s in Signal.values) s: _player()};
  final _interruptions = StreamController<void>.broadcast();
  StreamSubscription<AudioInterruptionEvent>? _interruptionSub;
  AudioSession? _session;

  /// Sounds and phrases play one after the other, in the order they were asked for.
  Future<void> _queue = Future.value();

  @override
  Stream<void> get interruptions => _interruptions.stream;

  @override
  Future<void> start() async {
    final session = _session = await AudioSession.instance;
    await session.configure(_config(duck: false));
    if (Platform.isIOS) await session.setActive(true);
    _interruptionSub = session.interruptionEventStream
        .where((e) => e.begin && e.type != AudioInterruptionType.duck)
        .listen((_) => _interruptions.add(null));

    // The silent loop keeps the app alive in the background (research R2).
    await _silence.setAsset('assets/sounds/silence.m4a');
    await _silence.setLoopMode(LoopMode.one);
    unawaited(_silence.play());
    for (final e in _sounds.entries) {
      await e.value.setAsset('assets/sounds/${e.key.name}.wav');
    }

    if (Platform.isIOS) await _tts.setSharedInstance(true);
    await _tts.awaitSpeakCompletion(true);
    await _tts.setLanguage(ttsLanguage);
    // A silent phrase loads the voice, so the first call is not late.
    await _tts.setVolume(0);
    await _tts.speak('ready');
    await _tts.setVolume(1);
  }

  Future<void> _enqueue(Future<void> Function() job) => _queue = _queue.then((_) async {
    try {
      await job();
    } on Object catch (e) {
      // A failed sound must not stop the timer.
      debugPrint('audio: $e');
    }
  });

  /// Other audio goes down in volume while [job] plays, then comes back.
  Future<void> _ducked(Future<void> Function() job) async {
    final session = _session!;
    if (Platform.isIOS) {
      await session.configure(_config(duck: true));
    } else {
      await session.setActive(true);
    }
    try {
      await job();
    } finally {
      if (Platform.isIOS) {
        await session.configure(_config(duck: false));
      } else {
        await session.setActive(false);
      }
    }
  }

  @override
  Future<void> signal(Signal signal) => _enqueue(
    () => _ducked(() async {
      final p = _sounds[signal]!;
      await p.seek(Duration.zero);
      await p.play(); // completes when the sound ends
    }),
  );

  @override
  Future<void> speak(String text) => _enqueue(() => _ducked(() => _tts.speak(text)));

  @override
  void status(PlayerStatus status) => _handler.show(status);

  @override
  Future<void> end() => _enqueue(() async {
    await _interruptionSub?.cancel();
    await _silence.dispose();
    for (final p in _sounds.values) {
      await p.dispose();
    }
    await _tts.stop();
    if (Platform.isIOS) await _session?.setActive(false);
    _handler.hide();
    await _interruptions.close();
  });
}
