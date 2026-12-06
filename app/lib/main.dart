import 'dart:async';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import 'db.dart';
import 'l10n/app_localizations.dart';
import 'screens/home_screen.dart';
import 'services.dart';
import 'silent_output.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final dir = await getApplicationDocumentsDirectory();
  final db = AppDb(NativeDatabase.createInBackground(File(p.join(dir.path, 'ai_coach.db'))));
  runApp(App(AppServices(
    db: db,
    createOutput: SilentOutput.new,
    keepAwake: (on) => unawaited(WakelockPlus.toggle(enable: on)),
  )));
}

class App extends StatelessWidget {
  const App(this.services, {super.key});

  final AppServices services;

  @override
  Widget build(BuildContext context) => MaterialApp(
        onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
        theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: Colors.red, brightness: Brightness.dark)),
        localizationsDelegates: const [
          AppLocalizations.delegate,
          GlobalMaterialLocalizations.delegate,
          GlobalWidgetsLocalizations.delegate,
          GlobalCupertinoLocalizations.delegate,
        ],
        supportedLocales: AppLocalizations.supportedLocales,
        home: HomeScreen(services),
      );
}
