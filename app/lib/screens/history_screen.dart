import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../db.dart';
import '../format.dart';
import '../l10n/app_localizations.dart';
import '../services.dart';
import 'summary_screen.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen(this.services, {super.key});

  final AppServices services;

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  late Future<List<Session>> _sessions = widget.services.db.allSessions();

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final date = DateFormat.yMMMd(Localizations.localeOf(context).toString()).add_Hm();
    return Scaffold(
      appBar: AppBar(title: Text(l.history)),
      body: FutureBuilder(
        future: _sessions,
        builder: (context, snapshot) {
          final items = snapshot.data;
          if (items == null) return const SizedBox.shrink();
          if (items.isEmpty) return Center(child: Text(l.noSessions));
          return ListView(children: [
            for (final s in items)
              ListTile(
                title: Text((jsonDecode(s.workoutJson) as Map<String, dynamic>)['title'] as String),
                subtitle: Text([
                  date.format(s.startedAt.toLocal()),
                  formatClock(s.activeMs),
                  if (s.effort != null) '${l.effort} ${s.effort}',
                ].join(' · ')),
                trailing: const Icon(Icons.chevron_right),
                onTap: () async {
                  await Navigator.of(context)
                      .push(MaterialPageRoute<void>(builder: (_) => SummaryScreen(widget.services, s)));
                  if (mounted) setState(() => _sessions = widget.services.db.allSessions());
                },
              ),
          ]);
        },
      ),
    );
  }
}
