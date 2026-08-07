import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import 'i_data_sources/i_auth_state_service_firebase_auth_data_source.dart';

class AuthStateServiceFirebaseAuthDataSourceImpl
    extends IAuthStateServiceFirebaseAuthDataSource {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  Stream<User?> authStateChanges() {
    try {
      return _auth.authStateChanges();
    } catch (e) {
      debugPrint('FirebaseAuthUserServiceImpl | authStateChanges | error: $e');
      rethrow;
    }
  }

  @override
  User? getCurrentAuthUser() {
    try {
      return _auth.currentUser;
    } catch (e) {
      debugPrint('FirebaseAuthUserServiceImpl | getCurrentUser | error: $e');
      return null;
    }
  }

  @override
  Future<void> reloadCurrentAuthUser() async {
    try {
      await _auth.currentUser?.reload();
    } catch (e) {
      debugPrint('FirebaseAuthUserServiceImpl | reloadCurrentUser | error: $e');
    }
  }
}
