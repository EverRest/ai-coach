import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../import_client.dart';
import '../l10n/app_localizations.dart';
import '../services.dart';
import 'import_review_screen.dart';
import 'server_screen.dart';

String importErrorText(AppLocalizations l, String code) => switch (code) {
  'bad_url' => l.errBadUrl,
  'unauthorized' => l.errUnauthorized,
  'no_workout' => l.errNoWorkout,
  'unreadable' => l.errUnreadable,
  'invalid_result' => l.errInvalidResult,
  'daily_limit' => l.errDailyLimit,
  'ai_unavailable' => l.errAiUnavailable,
  'too_large' => l.errTooLarge,
  'bad_input' => l.errBadInput,
  _ => l.errNetwork,
};

/// Paste a text or choose a photo, then convert it. The input stays after a failure.
class ImportScreen extends StatefulWidget {
  const ImportScreen(this.services, {super.key});

  final AppServices services;

  @override
  State<ImportScreen> createState() => _ImportScreenState();
}

class _ImportScreenState extends State<ImportScreen> {
  final _text = TextEditingController();
  Uint8List? _photo;
  String? _error;
  bool _busy = false;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  Future<void> _choose() async {
    final photo = await widget.services.pickPhoto();
    if (photo != null && mounted) setState(() => _photo = photo);
  }

  Future<void> _convert() async {
    final photo = _photo;
    final text = _text.text.trim();
    if (photo == null && text.isEmpty) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final server = await widget.services.db.server();
      final result = await widget.services.convert(server.url, server.token, {
        if (photo == null)
          'text': text
        else
          'image': {'media_type': photo.first == 0x89 ? 'image/png' : 'image/jpeg', 'data': base64Encode(photo)},
      });
      if (!mounted) return;
      await Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => ImportReviewScreen(widget.services, result, text: text, photo: photo),
        ),
      );
    } on ImportError catch (e) {
      if (mounted) setState(() => _error = e.code);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final photo = _photo;
    final error = _error;
    return Scaffold(
      appBar: AppBar(title: Text(l.importTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (photo == null) ...[
            TextField(
              controller: _text,
              minLines: 6,
              maxLines: 14,
              maxLength: 20000,
              decoration: InputDecoration(hintText: l.importHint, border: const OutlineInputBorder()),
            ),
            TextButton.icon(
              onPressed: _busy ? null : _choose,
              icon: const Icon(Icons.photo),
              label: Text(l.choosePhoto),
            ),
          ] else ...[
            Image.memory(photo, height: 240),
            TextButton(onPressed: _busy ? null : () => setState(() => _photo = null), child: Text(l.removePhoto)),
          ],
          if (error != null)
            Text(importErrorText(l, error), style: TextStyle(color: Theme.of(context).colorScheme.error)),
          if (error == 'bad_url' || error == 'unauthorized')
            TextButton(
              onPressed: () =>
                  Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => ServerScreen(widget.services))),
              child: Text(l.setUpServer),
            ),
          const SizedBox(height: 8),
          if (_busy) ...[
            const Center(child: CircularProgressIndicator()),
            const SizedBox(height: 8),
            Text(l.converting, textAlign: TextAlign.center),
          ] else
            FilledButton(onPressed: _convert, child: Text(l.convert)),
        ],
      ),
    );
  }
}
