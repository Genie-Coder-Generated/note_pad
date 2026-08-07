import 'dart:async';
import 'dart:convert'; // For utf8.encode

import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:path_provider/path_provider.dart';

Future<void> registerHydrateBloc() async {
  try {
    const password = 'hydration';
    final bytesKey = sha256.convert(utf8.encode(password)).bytes;

    HydratedBloc.storage = await HydratedStorage.build(
        storageDirectory: kIsWeb
            ? HydratedStorageDirectory.web
            : HydratedStorageDirectory((await getTemporaryDirectory()).path),
        encryptionCipher: HydratedAesCipher(bytesKey));
    debugPrint(
        'registerHydrateBloc | storage: ${HydratedBloc.storage.read('isIntroOpenedBefore')}');
  } catch (e) {
    debugPrint('registerHydrateBloc | error: $e');
  }
}
