import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:language_translator/language_translator.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:root_land/root_land.dart';
import 'package:router/router.dart';
import 'package:theme/theme.dart';
import 'package:theme_setting/theme_setting.dart';

class MyMaterialApp extends StatelessWidget {
  const MyMaterialApp({super.key});

  @override
  Widget build(BuildContext context) {
    final isDarkMode = context.watch<DarkModeHydratedCubit>().state;
    final Locale locale = context.watch<HydratedLanguageCubit>().state;

    debugPrint(
      'MyMaterialApp | build | HydratedLanguageCubit locale languageCode: ${locale.languageCode} countryCode: ${locale.countryCode} ',
    );

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      navigatorKey: navigator.navigatorKey,

      // Theme setup
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,

      // Localization Language Setup
      locale: locale,
      supportedLocales: AppLanguage.supportedLanguages,
      localizationsDelegates: const [
        Translate.delegate,
        ...GlobalMaterialLocalizations.delegates,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],

      // Route generator
      onGenerateRoute: AppRouterGenerator.generateRoute,

      // Initial screen
      home: const RootLandScreen(),
    );
  }
}
