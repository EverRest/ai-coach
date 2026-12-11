import 'package:flutter/material.dart';

import '../l10n/app_localizations.dart';
import '../services.dart';

/// The address and the token of the import server.
class ServerScreen extends StatefulWidget {
  const ServerScreen(this.services, {super.key});

  final AppServices services;

  @override
  State<ServerScreen> createState() => _ServerScreenState();
}

class _ServerScreenState extends State<ServerScreen> {
  final _url = TextEditingController();
  final _token = TextEditingController();

  @override
  void initState() {
    super.initState();
    widget.services.db.server().then((s) {
      if (!mounted) return;
      _url.text = s.url;
      _token.text = s.token;
    });
  }

  @override
  void dispose() {
    _url.dispose();
    _token.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    await widget.services.db.setServer(_url.text.trim(), _token.text.trim());
    if (mounted && Navigator.of(context).canPop()) Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(l.serverSettings)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _url,
            keyboardType: TextInputType.url,
            autocorrect: false,
            decoration: InputDecoration(labelText: l.serverUrl),
          ),
          TextField(
            controller: _token,
            obscureText: true,
            decoration: InputDecoration(labelText: l.serverToken),
          ),
          const SizedBox(height: 16),
          FilledButton(onPressed: _save, child: Text(l.save)),
        ],
      ),
    );
  }
}
