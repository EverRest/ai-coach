import 'package:flutter/material.dart';
import 'package:player_engine/player_engine.dart';

import '../l10n/app_localizations.dart';
import '../services.dart';
import 'server_screen.dart';
import 'setup_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen(this.services, {super.key});

  final AppServices services;

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  Stance? _stance;
  bool _voice = true;
  bool _awake = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final db = widget.services.db;
    final (stance, voice, awake) = (await db.stance(), await db.voiceEnabled(), await db.keepScreenOn());
    if (mounted) {
      setState(() {
        _stance = stance;
        _voice = voice;
        _awake = awake;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final db = widget.services.db;
    final stance = _stance;
    return Scaffold(
      appBar: AppBar(title: Text(l.settings)),
      body: stance == null
          ? const SizedBox.shrink()
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(l.stance, style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                SegmentedButton<Stance>(
                  showSelectedIcon: false,
                  segments: [
                    ButtonSegment(value: Stance.orthodox, label: Text(l.orthodox)),
                    ButtonSegment(value: Stance.southpaw, label: Text(l.southpaw)),
                  ],
                  selected: {stance},
                  onSelectionChanged: (s) {
                    setState(() => _stance = s.first);
                    db.setStance(s.first);
                  },
                ),
                const SizedBox(height: 8),
                SwitchListTile(
                  title: Text(l.voiceCues),
                  value: _voice,
                  onChanged: (v) {
                    setState(() => _voice = v);
                    db.setVoiceEnabled(v);
                  },
                ),
                SwitchListTile(
                  title: Text(l.keepScreenOn),
                  value: _awake,
                  onChanged: (v) {
                    setState(() => _awake = v);
                    db.setKeepScreenOn(v);
                  },
                ),
                ListTile(
                  title: Text(l.serverSettings),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => Navigator.of(context)
                      .push(MaterialPageRoute<void>(builder: (_) => ServerScreen(widget.services))),
                ),
                ListTile(
                  title: Text(l.trainingSetup),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () async {
                    await Navigator.of(context)
                        .push(MaterialPageRoute<void>(builder: (_) => SetupScreen(widget.services)));
                    final stance = await db.stance();
                    if (mounted) setState(() => _stance = stance);
                  },
                ),
              ],
            ),
    );
  }
}
