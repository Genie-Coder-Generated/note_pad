import 'package:auth/data/firebase_auth/data_sources/i_data_sources/i_phone_verification_service_firebase_auth_data_source.dart';
import 'package:auth/domain/repositories/i_repositories/i_phone_verification_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';

class PhoneVerificationRepositoryFirebaseAuthDataSourceImpl
    extends IPhoneVerificationRepository {
  PhoneVerificationRepositoryFirebaseAuthDataSourceImpl(
      {required this.iPhoneVerificationService});

  final IPhoneVerificationServiceFirebaseAuthDataSource
      iPhoneVerificationService;

  @override
  Future<Either<IFailure, bool>> verifyOtpCode(String otpCode) async {
    try {
      final bool verified =
          await iPhoneVerificationService.verifyOtpCode(otpCode: otpCode);

      if (verified) {
        return Right<IFailure, bool>(verified);
      }
      return const Left<IFailure, bool>(
          AuthFailure(AuthFailureType.invalidVerificationCode));
    } catch (e) {
      debugPrint(
          'PhoneVerificationRepositoryFirebaseAuthDataSourceImpl | verifyOtpCode | error: $e');
      return const Left<IFailure, bool>(
          AuthFailure(AuthFailureType.networkRequestFailed));
    }
  }

  @override
  Future<Either<IFailure, bool>> verifyPhoneNumber(String phoneNumber) async {
    try {
      await iPhoneVerificationService.verifyPhoneNumber(
          phoneNumber: phoneNumber);

      return const Right<IFailure, bool>(true);
    } catch (e) {
      debugPrint(
          'PhoneVerificationRepositoryFirebaseAuthDataSourceImpl | verifyPhoneNumber | error: $e');

      return const Left<IFailure, bool>(
          AuthFailure(AuthFailureType.phoneAlreadyInUse));
    }
  }
}
