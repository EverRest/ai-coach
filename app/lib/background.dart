/// The foreground service and the lock screen status (research R2, R5).
library;

import 'package:audio_service/audio_service.dart';

import 'player_output.dart';

class PlayerAudioHandler extends BaseAudioHandler {
  /// Shows the phase and its time on the lock screen and in the notification.
  void show(PlayerStatus s) {
    mediaItem.add(
      MediaItem(
        id: 'workout',
        title: s.title,
        duration: Duration(milliseconds: s.durationMs),
      ),
    );
    playbackState.add(
      PlaybackState(
        playing: s.playing,
        processingState: AudioProcessingState.ready,
        updatePosition: Duration(milliseconds: s.positionMs),
        speed: s.playing ? 1 : 0, // the system moves the position on its own while playing
      ),
    );
  }

  void hide() => playbackState.add(PlaybackState());
}

Future<PlayerAudioHandler> initBackground() => AudioService.init(
  builder: PlayerAudioHandler.new,
  config: const AudioServiceConfig(
    androidNotificationChannelId: 'com.aicoach.workout',
    androidNotificationChannelName: 'Workout',
  ),
);
