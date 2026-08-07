import 'package:auth/domain/entities/email_verification_checker_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';

abstract class IEmailVerificationRepositoryFirebaseAuthDataSource {
  Future<Either<IFailure, EmailVerificationCheckerEntity>>
      checkEmailHasVerified();

  Future<Either<IFailure, bool>> sendEmailVerifyLink();
}
