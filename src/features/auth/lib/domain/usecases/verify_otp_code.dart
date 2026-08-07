import 'package:auth/domain/repositories/i_repositories/i_phone_verification_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';

class VerifyOtpCode extends IEitherUseCase<bool, String> {
  final IPhoneVerificationRepository _iPhoneVerificationRepository;

  VerifyOtpCode(this._iPhoneVerificationRepository);

  @override
  Future<Either<IFailure, bool>> call(String params) async =>
      _iPhoneVerificationRepository.verifyOtpCode(params);
}
