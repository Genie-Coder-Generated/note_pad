import 'package:auth/data/fire_store_data_sources/i_data_sources/i_user_account_service_fire_store_data_source.dart';
import 'package:auth/data/models/user_account_model.dart';
import 'package:auth/domain/entities/current_user_entity.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import 'i_data_sources/i_auth_state_service_firebase_auth_data_source.dart';
import 'i_data_sources/i_current_user_service_firebase_auth_data_source.dart';
import 'i_data_sources/i_phone_auth_update_service_firebase_auth_data_source.dart';
import 'i_data_sources/i_phone_update_service_firebase_data_source.dart';

class PhoneUpdateServiceFirebaseAuthDataSourceImpl
    implements IPhoneUpdateServiceFirebaseAuthDataSource {
  PhoneUpdateServiceFirebaseAuthDataSourceImpl({
    required this.iPhoneAuthServiceFirebaseAuthDataSource,
    required this.iAuthStateServiceFirebaseAuthDataSource,
    required this.iUserAccountServiceFireStoreDataSource,
    required this.iCurrentUserServiceFirebaseAuthDataSource,
  });

  final IAuthStateServiceFirebaseAuthDataSource
  iAuthStateServiceFirebaseAuthDataSource;
  final IPhoneAuthUpdateServiceFirebaseAuthDataSource
  iPhoneAuthServiceFirebaseAuthDataSource;
  final IUserAccountServiceFireStoreDataSource
  iUserAccountServiceFireStoreDataSource;

  final ICurrentUserServiceFirebaseAuthDataSource
  iCurrentUserServiceFirebaseAuthDataSource;

  final FirebaseAuth _auth = FirebaseAuth.instance;

  @override
  Future<bool> updatePhone({
    required PhoneAuthCredential phoneCredential,
  }) async {
    try {
      final bool verified = await iPhoneAuthServiceFirebaseAuthDataSource
          .updatePhone(phoneCredential: phoneCredential);

      if (verified) {
        await iAuthStateServiceFirebaseAuthDataSource.reloadCurrentAuthUser();
        User? user = iAuthStateServiceFirebaseAuthDataSource
            .getCurrentAuthUser();

        final CurrentUserEntity? currentUserEntity =
            iCurrentUserServiceFirebaseAuthDataSource.currentUser;

        debugPrint(
          'PhoneUpdateServiceFirebaseDataSourceImpl | updatePhone | user phoneNumber: ${user?.phoneNumber} currentUserEntity mobile: ${currentUserEntity?.mobile}',
        );

        if (user == null) {
          await _auth.signInWithCredential(phoneCredential);
        } else {
          final UserAccountModel userModel = UserAccountModel(
            uid: user.uid,
            mobile: user.phoneNumber,
            isMobileVerified: true,
          );

          final String? uid = await iUserAccountServiceFireStoreDataSource
              .setUserAccount(user: userModel);

          debugPrint(
            'PhoneUpdateServiceFirebaseDataSourceImpl | updatePhone | uid: $uid ${uid != null}',
          );

          return uid != null;
        }
      }

      return false;
    } catch (e) {
      debugPrint(
        'PhoneCrudServiceFireStoreDataSource | updatePhone | error: $e',
      );
      return false;
    }
  }
}

// CurrentUserModel currentUserModel =
//     CurrentUserModel(mobile: user.phoneNumber);

// return await iFireStoreDbCrudService.setDocument(
//   id: user.uid,
//   data: currentUserModel.toJson(),
//   collectionPath: AuthFirebasePathCollectionConst.usersCollection,
//   successTxt: AuthTxtConst.phoneNumberUpdatedSuccessfully,
// );
