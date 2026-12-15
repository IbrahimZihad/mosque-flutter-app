import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'core/app_controller.dart';
import 'core/app_scope.dart';
import 'core/app_theme.dart';
import 'screens/app_shell.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('sv_SE');
  await initializeDateFormatting('en_GB');
  final controller = await AppController.load();
  runApp(HalmstadMoskeApp(controller: controller));
}

class HalmstadMoskeApp extends StatelessWidget {
  const HalmstadMoskeApp({super.key, required this.controller});

  final AppController controller;

  @override
  Widget build(BuildContext context) {
    return AppScope(
      controller: controller,
      child: Builder(
        builder: (context) {
          final current = AppScope.of(context);
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            onGenerateTitle: (context) =>
                AppScope.of(context).strings.home.heroTitle,
            theme: AppTheme.dark(),
            locale: Locale(current.locale),
            supportedLocales: const [
              Locale('sv'),
              Locale('en'),
            ],
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            home: const AppShell(),
          );
        },
      ),
    );
  }
}
