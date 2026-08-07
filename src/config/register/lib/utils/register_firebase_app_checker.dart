import 'dart:async';
import 'dart:io' show Platform;

import 'package:firebase_app_check/firebase_app_check.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:register/config/firebase_keys.dart';

Future<void> registerFirebaseAppChecker() async {
  try {
    if (kIsWeb) {
      await FirebaseAppCheck.instance.activate(
        providerWeb: ReCaptchaV3Provider(
           FirebaseKeys.reCaptchaSiteKey,
        ),
      );
    } else if (Platform.isAndroid) {
      await FirebaseAppCheck.instance.activate(
        providerAndroid: const AndroidPlayIntegrityProvider(),
      );
    } else if (Platform.isIOS) {
      await FirebaseAppCheck.instance.activate(
        providerApple: const AppleAppAttestProvider(),
      );
    }
  } catch (e, stackTrace) {
    debugPrint(
      'registerFirebaseAppChecker | error: $e \nstack trace: $stackTrace',
    );
  }
}
