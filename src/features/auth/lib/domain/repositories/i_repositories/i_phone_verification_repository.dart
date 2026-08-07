import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';

abstract class IPhoneVerificationRepository {
  Future<Either<IFailure, bool>> verifyPhoneNumber(String phoneNumber);

  Future<Either<IFailure, bool>> verifyOtpCode(String otpCode);
}
