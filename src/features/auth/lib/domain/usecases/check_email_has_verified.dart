import 'package:auth/domain/entities/email_verification_checker_entity.dart';
import 'package:auth/domain/repositories/i_repositories/i_email_verification_repository_firebase_auth_data_source.dart';
import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';

class CheckEmailHasVerified
    extends IEitherUseCase<EmailVerificationCheckerEntity, NoParams> {
  final IEmailVerificationRepositoryFirebaseAuthDataSource
      _iEmailVerificationRepository;

  CheckEmailHasVerified(this._iEmailVerificationRepository);

  @override
  Future<Either<IFailure, EmailVerificationCheckerEntity>> call(
          NoParams params) async =>
      await _iEmailVerificationRepository.checkEmailHasVerified();
}
