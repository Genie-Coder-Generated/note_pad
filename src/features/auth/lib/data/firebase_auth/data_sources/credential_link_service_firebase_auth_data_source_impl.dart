import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import 'i_data_sources/i_credential_link_service_firebase_auth_data_source.dart';

class CredentialLinkServiceFirebaseAuthDataSourceImpl
    extends ICredentialLinkServiceFirebaseAuthDataSource {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  Future<UserCredential?> linkWithCredential(AuthCredential credential) async {
    try {
      UserCredential? userCredential =
          await _auth.currentUser?.linkWithCredential(credential);
      debugPrint(
          'CredentialLinkServiceFirebaseAuthDataSourceImpl | linkWithCredential | userCredential: ${userCredential.toString()}');

      return userCredential;
    } catch (e) {
      debugPrint(
          'CredentialLinkServiceFirebaseAuthDataSourceImpl | linkWithCredential | error: $e');
      return null;
    }
  }
}
