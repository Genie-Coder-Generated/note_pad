import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import 'i_data_sources/i_auth_user_update_service_firebase_auth_data_source.dart';

class AuthUserUpdateServiceFirebaseAuthDataSourceImpl
    extends IAuthUserUpdateServiceFirebaseAuthDataSource {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  Future<void> updateUserName({String? name}) async {
    try {
      await _auth.currentUser?.updateDisplayName(name);
    } catch (e) {
      debugPrint(
          'AuthUserServiceFirebaseAuthProviderImpl | updateUserName | error: $e');
    }
  }
}
