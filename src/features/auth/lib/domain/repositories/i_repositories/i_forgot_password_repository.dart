import 'package:auth/domain/entities/forgot_password_request_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';

abstract class IForgotPasswordRepository {
  Future<Either<IFailure, bool>> sendForgotPasswordRequest(
      ForgotPasswordRequestEntity forgotPasswordRequestEntity);
}
