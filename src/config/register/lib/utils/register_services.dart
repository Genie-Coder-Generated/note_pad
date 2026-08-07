import 'dart:async';
import 'package:flutter/material.dart';
import 'package:register/dependency_injection/get_it_di_register.dart';
import 'package:register/utils/hydrated_bloc_register.dart';
import 'package:language_translator/language_translator.dart';

import 'package:register/utils/register_firebase_services.dart';

Future<void> registerServices() async {
  try {
    // Optional: override AppLanguage config
    // First: configure AppLanguage
    initializeLanguageConfig(defaultLanguageCode: 'en');

    await registerFirebaseServices();

    // Then register DI (so cubit picks up the config)
    // // unawaited(setup());
    await registerGetItDI();
    await registerHydrateBloc();
  } catch (e) {
    debugPrint('registerServices | error: $e');
  }
}
