import 'package:auth/data/models/current_user_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import 'i_data_sources/i_current_user_service_firebase_auth_data_source.dart';

class CurrentUserServiceFirebaseAuthDataSourceImpl
    extends ICurrentUserServiceFirebaseAuthDataSource {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  Stream<CurrentUserModel?> onCurrentUserStateChanged() {
    try {
      _auth.currentUser?.reload();
      return _auth.authStateChanges().map((user) {
        debugPrint(
            'CurrentUserServiceFirebaseAuthDataSourceImpl | onCurrentUserStateChanged | user: ${user?.toString()}');
        return user == null ? null : CurrentUserModel.fromFirebaseUser(user);
      });
    } catch (e) {
      debugPrint(
          'CurrentUserServiceFirebaseAuthDataSourceImpl | onCurrentUserStateChanged | error: $e');

      rethrow;
    }
  }

  @override
  CurrentUserModel? get currentUser {
    User? user = _auth.currentUser;
    return user == null ? null : CurrentUserModel.fromFirebaseUser(user);
  }
}
