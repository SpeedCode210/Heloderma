import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:heloderma/core/router/main_screen.dart';
import 'package:heloderma/core/theme/colors.dart' as HelodermaColors;
import 'package:heloderma/l10n/app_localizations.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      onGenerateTitle: (context) => AppLocalizations.of(context)!.appTitle,
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: HelodermaColors.darkBlue),
      ),
      locale: const Locale('fr'), // temporaire, remplacé par LocaleCubit en A8
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: const [Locale('fr'), Locale('ar')],
      home: const MainScreen(),
    );
  }
}
