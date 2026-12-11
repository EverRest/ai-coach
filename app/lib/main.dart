import 'dart:async';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import 'audio.dart';
import 'background.dart';
import 'db.dart';
import 'l10n/app_localizations.dart';
import 'library_store.dart';
import 'program_store.dart';
import 'screens/home_screen.dart';
import 'services.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final dir = await getApplicationDocumentsDirectory();
  final db = AppDb(NativeDatabase.createInBackground(File(p.join(dir.path, 'ai_coach.db'))));
  final handler = await initBackground();
  runApp(
    App(
      AppServices(
        db: db,
        library: await loadLibrary(rootBundle),
        programs: await loadPrograms(rootBundle),
        askSetup: true,
        createOutput: () => AudioOutput(handler),
        keepAwake: (on) => unawaited(WakelockPlus.toggle(enable: on)),
      ),
    ),
  );
}

class App extends StatelessWidget {
  const App(this.services, {super.key});

  final AppServices services;

  @override
  Widget build(BuildContext context) => MaterialApp(
    onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
    theme: ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.red, brightness: Brightness.dark),
    ),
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
