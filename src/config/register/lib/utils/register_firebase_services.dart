import 'dart:async';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:register/config/firebase_options.dart';
import 'package:register/utils/register_firebase_app_checker.dart';


Future<void> registerFirebaseServices() async {
  try {
      await registerFirebase();
      await registerFirebaseAppChecker();
  } catch (e, stackTrace) {
    debugPrint('registerFirebaseServices | error: $e \nstack trace: $stackTrace');
  }
}

Future<void> registerFirebase() async {
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions.currentPlatform,
    );
  } catch (e, stackTrace) {
    debugPrint('registerFirebase | error: $e \nstack trace: $stackTrace');
  }
}

