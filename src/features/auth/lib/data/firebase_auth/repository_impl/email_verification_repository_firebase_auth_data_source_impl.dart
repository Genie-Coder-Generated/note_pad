import 'package:auth/data/firebase_auth/data_sources/i_data_sources/i_auth_state_service_firebase_auth_data_source.dart';
import 'package:auth/data/firebase_auth/data_sources/i_data_sources/i_email_verification_service_firebase_auth_data_source.dart';
import 'package:auth/domain/entities/email_verification_checker_entity.dart';
import 'package:auth/domain/repositories/i_repositories/i_email_verification_repository_firebase_auth_data_source.dart';
import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

// implement authentication logic
class FirebaseEmailVerificationRepoImpl
    extends IEmailVerificationRepositoryFirebaseAuthDataSource {
  final IAuthStateServiceFirebaseAuthDataSource
      iAuthStateServiceFirebaseAuthDataSource;
  final IEmailVerificationServiceFirebaseAuthDataSource
      iEmailVerificationServiceFirebaseAuthDataSource;

  FirebaseEmailVerificationRepoImpl({
    required this.iAuthStateServiceFirebaseAuthDataSource,
    required this.iEmailVerificationServiceFirebaseAuthDataSource,
  });

  @override
  Future<Either<IFailure, EmailVerificationCheckerEntity>>
      checkEmailHasVerified() async {
    try {
      bool isVerified = await iEmailVerificationServiceFirebaseAuthDataSource
          .checkEmailHasVerified();
      String? email =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.email;
      debugPrint('The Email: $email is Verified: $isVerified');

      return Right<AuthFailure, EmailVerificationCheckerEntity>(
          EmailVerificationCheckerEntity(email: email, isVerified: isVerified));
    } catch (e) {
      debugPrint('verificationRepo checkEmailVerification | error: $e');
      return const Left<AuthFailure, EmailVerificationCheckerEntity>(
          AuthFailure(AuthFailureType.userNotFound));
    }
  }

  @override
  Future<Either<IFailure, bool>> sendEmailVerifyLink() async {
    try {
      User? currentUser =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser();
      if (currentUser != null) {
        await iEmailVerificationServiceFirebaseAuthDataSource
            .sendEmailVerification(user: currentUser);
        return const Right<AuthFailure, bool>(true);
      }
      return const Left<AuthFailure, bool>(
          AuthFailure(AuthFailureType.userNotFound));
    } catch (e) {
      debugPrint('verificationRepo checkEmailVerification | error: $e');
      return const Left<AuthFailure, bool>(
          AuthFailure(AuthFailureType.userNotFound));
    }
  }
}
