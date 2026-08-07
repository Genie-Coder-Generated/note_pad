import 'package:auth/domain/entities/forgot_password_request_entity.dart';
import 'package:auth/domain/repositories/i_repositories/i_forgot_password_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';


class SendForgotPasswordRequest
    extends IEitherUseCase<bool, ForgotPasswordRequestEntity> {
  final IForgotPasswordRepository _forgotPasswordRepository;

  SendForgotPasswordRequest(this._forgotPasswordRepository);

  @override
  Future<Either<IFailure, bool>> call(
          ForgotPasswordRequestEntity params) async =>
      _forgotPasswordRepository.sendForgotPasswordRequest(params);
}
