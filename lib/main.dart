import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:heloderma/core/router/main_screen.dart';
import 'package:heloderma/core/services/app_analytics.dart';
import 'package:heloderma/core/services/update_notifications.dart';
import 'package:heloderma/core/theme/colors.dart' as HelodermaColors;
import 'package:heloderma/features/profile/logic/profile_cubit.dart';
import 'package:heloderma/features/summary/logic/summary_cubit.dart';
import 'package:heloderma/l10n/app_localizations.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

import 'features/conditions/logic/conditions_cubit.dart';

import 'features/documents/logic/document_cubit.dart';
import 'features/visits/logic/visit_cubit.dart';
import 'features/settings/logic/local_cubit.dart';
import 'features/treatments/logic/treatment_cubit.dart';
import 'features/appointments/logic/appointment_cubit.dart';

import 'package:firebase_core/firebase_core.dart';

import 'firebase_options.dart';

Future<void> initMyApp() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting();
  DateFormat.useNativeDigitsByDefaultFor('ar', false);

  if (Platform.isLinux || Platform.isWindows) {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  }
}

Future<void> main() async {
  await initMyApp();
  WidgetsFlutterBinding.ensureInitialized();

  final firebaseSupported =
      kIsWeb ||
      switch (defaultTargetPlatform) {
        TargetPlatform.android ||
        TargetPlatform.iOS ||
        TargetPlatform.macOS ||
        TargetPlatform.windows => true,
        TargetPlatform.fuchsia || TargetPlatform.linux => false,
      };

  if (firebaseSupported) {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
    AppAnalytics.initialize();
    await UpdateNotifications.initialize();
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => LocaleCubit()),
        BlocProvider(create: (_) => TreatmentCubit()),
        BlocProvider(create: (_) => AppointmentCubit()),
        BlocProvider(create: (_) => DocumentCubit()),
        BlocProvider(create: (_) => ProfileCubit()),
        BlocProvider(create: (_) => SummaryCubit()),
        BlocProvider(
          create: (context) => VisitCubit(context.read<DocumentCubit>()),
        ),
        BlocProvider(
          create: (context) => ConditionsCubit(
            appointmentCubit: context.read<AppointmentCubit>(),
            documentCubit: context.read<DocumentCubit>(),
            treatmentCubit: context.read<TreatmentCubit>(),
            visitCubit: context.read<VisitCubit>(),
          )..load(),
        ),
      ],

      child: BlocBuilder<LocaleCubit, Locale>(
        builder: (context, locale) {
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            navigatorObservers: AppAnalytics.navigatorObservers,
            onGenerateTitle: (context) =>
                AppLocalizations.of(context)!.appTitle,
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(
                seedColor: HelodermaColors.darkBlue,
              ),
            ),
            locale: locale,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: const [Locale('en'), Locale('fr'), Locale('ar')],
            home: const MainScreen(),
          );
        },
      ),
    );
  }
}
