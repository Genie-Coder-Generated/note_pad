import 'package:auth/domain/repositories/i_repositories/i_email_verification_repository_firebase_auth_data_source.dart';
import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';

class SendEmailVerifyLink extends IEitherUseCase<bool, NoParams> {
  final IEmailVerificationRepositoryFirebaseAuthDataSource
      _iEmailVerificationRepository;

  SendEmailVerifyLink(this._iEmailVerificationRepository);

  @override
  Future<Either<IFailure, bool>> call(NoParams params) async =>
      await _iEmailVerificationRepository.sendEmailVerifyLink();
}
