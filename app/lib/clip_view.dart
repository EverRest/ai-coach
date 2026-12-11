/// A muted looping clip with slow motion; mirrored for southpaw (FR-005, FR-006).
library;

import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

import 'l10n/app_localizations.dart';

class ClipView extends StatefulWidget {
  const ClipView({required this.clips, required this.mirrored, super.key});

  /// Angle (`front`, `side`) to asset path. Not empty.
  final Map<String, String> clips;
  final bool mirrored;

  @override
  State<ClipView> createState() => _ClipViewState();
}

class _ClipViewState extends State<ClipView> {
  VideoPlayerController? _controller;
  late String _angle = widget.clips.keys.first;
  bool _slow = false;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _open();
  }

  Future<void> _open() async {
    final old = _controller;
    final controller = VideoPlayerController.asset(widget.clips[_angle]!);
    _controller = controller;
    await old?.dispose();
    try {
      await controller.initialize();
      await controller.setLooping(true);
      await controller.setVolume(0);
      await controller.setPlaybackSpeed(_slow ? 0.5 : 1);
      await controller.play();
    } catch (e) {
      debugPrint('Clip failed: ${widget.clips[_angle]}: $e'); // text only (edge case)
      _failed = true;
    }
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = _controller;
    if (_failed || c == null || !c.value.isInitialized) return const SizedBox.shrink();
    final l = AppLocalizations.of(context);
    return Column(
      children: [
        AspectRatio(
          aspectRatio: c.value.aspectRatio,
          child: Transform.flip(flipX: widget.mirrored, child: VideoPlayer(c)),
        ),
        Wrap(
          spacing: 8,
          children: [
            if (widget.clips.length > 1)
              for (final angle in widget.clips.keys)
                ChoiceChip(
                  label: Text(angle == 'front' ? l.angleFront : l.angleSide),
                  selected: angle == _angle,
                  onSelected: (_) {
                    _angle = angle;
                    _open();
                  },
                ),
            FilterChip(
              label: Text(l.slowMotion),
              selected: _slow,
              onSelected: (v) async {
                _slow = v;
                await c.setPlaybackSpeed(v ? 0.5 : 1);
                setState(() {});
              },
            ),
          ],
        ),
      ],
    );
  }
}
