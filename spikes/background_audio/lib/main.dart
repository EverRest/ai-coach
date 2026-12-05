// Throwaway spike (tasks T010-T012). Proves: signals stay on time with the screen
// locked, and other music ducks only during a cue.
import 'dart:async';
import 'dart:io';

import 'package:audio_service/audio_service.dart';
import 'package:audio_session/audio_session.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:just_audio/just_audio.dart';
import 'package:path_provider/path_provider.dart';

const every = Duration(seconds: 5);

AudioSessionConfiguration config({required bool duck}) => AudioSessionConfiguration(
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

AudioPlayer newPlayer() => AudioPlayer(
      handleInterruptions: false,
      handleAudioSessionActivation: false,
      androidApplyAudioAttributes: false,
    );

class Handler extends BaseAudioHandler {
  void show(bool running) => playbackState.add(PlaybackState(
        playing: running,
        processingState: running ? AudioProcessingState.ready : AudioProcessingState.idle,
        controls: [if (running) MediaControl.stop],
      ));
}

late final Handler handler;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  handler = await AudioService.init(
    builder: Handler.new,
    config: const AudioServiceConfig(
      androidNotificationChannelId: 'com.aicoach.spike',
      androidNotificationChannelName: 'Spike',
    ),
  );
  runApp(const MaterialApp(home: Spike()));
}

class Spike extends StatefulWidget {
  const Spike({super.key});
  @override
  State<Spike> createState() => _SpikeState();
}

class _SpikeState extends State<Spike> {
  final clock = Stopwatch();
  final silence = newPlayer();
  final beep = newPlayer();
  final tts = FlutterTts();
  Timer? timer;
  File? log;
  int cues = 0, late100 = 0, maxLate = 0;
  bool cueRunning = false;

  Future<void> start() async {
    final session = await AudioSession.instance;
    await session.configure(config(duck: false));
    // iOS: keep the session active for the whole run.
    if (Platform.isIOS) {
      await session.setActive(true);
      await tts.setSharedInstance(true);
    }
    await tts.awaitSpeakCompletion(true);
    await tts.setLanguage('en-US');
    await silence.setAsset('assets/silence.m4a');
    await silence.setLoopMode(LoopMode.one);
    unawaited(silence.play());
    await beep.setAsset('assets/work.wav');
    handler.mediaItem.add(const MediaItem(id: 'spike', title: 'Audio spike running'));
    handler.show(true);

    final dir = await getApplicationDocumentsDirectory();
    log = File('${dir.path}/timing.log')..writeAsStringSync('due_ms,late_ms\n');
    cues = late100 = maxLate = 0;
    clock
      ..reset()
      ..start();
    var next = every;
    timer = Timer.periodic(const Duration(milliseconds: 50), (_) {
      final now = clock.elapsed;
      if (now >= next) {
        final late = (now - next).inMilliseconds;
        log!.writeAsStringSync('${next.inMilliseconds},$late\n', mode: FileMode.append);
        cues++;
        if (late > 100) late100++;
        if (late > maxLate) maxLate = late;
        next += every;
        unawaited(cue());
      }
      setState(() {});
    });
  }

  Future<void> cue() async {
    if (cueRunning) return;
    cueRunning = true;
    final session = await AudioSession.instance;
    if (Platform.isIOS) {
      await session.configure(config(duck: true));
    } else {
      await session.setActive(true);
    }
    await beep.seek(Duration.zero);
    await beep.play();
    await beep.pause();
    await tts.speak('jab, cross, pivot');
    if (Platform.isIOS) {
      await session.configure(config(duck: false));
    } else {
      await session.setActive(false);
    }
    cueRunning = false;
  }

  Future<void> stop() async {
    timer?.cancel();
    clock.stop();
    await silence.stop();
    handler.show(false);
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final e = clock.elapsed;
    return Scaffold(
      body: Center(
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text('${e.inMinutes}:${(e.inSeconds % 60).toString().padLeft(2, '0')}',
              style: const TextStyle(fontSize: 72)),
          Text('cues: $cues\nmax late: $maxLate ms\nlate > 100 ms: $late100',
              style: const TextStyle(fontSize: 24), textAlign: TextAlign.center),
          const SizedBox(height: 24),
          FilledButton(
            onPressed: () => clock.isRunning ? stop() : start(),
            child: Text(clock.isRunning ? 'Stop' : 'Start'),
          ),
        ]),
      ),
    );
  }
}
