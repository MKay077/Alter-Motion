import 'package:flutter/material.dart';
import 'core/settings_store.dart';
import 'core/theme.dart';
import 'features/home/home_screen.dart';
import 'features/onboarding/disclaimer_screen.dart';
import 'features/onboarding/terms_screen.dart';
import 'features/project/project_store.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final settings = await SettingsStore.open();
  final projects = await ProjectStore.open();
  runApp(AlterMotionApp(settings: settings, projects: projects));
}

class AlterMotionApp extends StatelessWidget {
  final SettingsStore settings;
  final ProjectStore projects;
  const AlterMotionApp({super.key, required this.settings, required this.projects});

  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Alter Motion',
        debugShowCheckedModeBanner: false,
        theme: AlterPalette.defaults.build(),
        home: _Gate(settings: settings, projects: projects),
      );
}

/// Terms -> Disclaimer -> Home. Shown only when the current terms version is not yet accepted.
class _Gate extends StatefulWidget {
  final SettingsStore settings;
  final Proj
