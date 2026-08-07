import 'package:auth/data/data_sources/i_data_sources/i_forgot_password_service.dart';
import 'package:auth/data/models/forgot_password_request_model.dart';
import 'package:auth/domain/entities/forgot_password_request_entity.dart';
import 'package:auth/domain/repositories/i_repositories/i_forgot_password_repository.dart';
import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';

class ForgotPasswordRepositoryImpl extends IForgotPasswordRepository {
  final IForgotPasswordService iForgotPasswordService;

  ForgotPasswordRepositoryImpl({required this.iForgotPasswordService});

  @override
  Future<Either<IFailure, bool>> sendForgotPasswordRequest(
      ForgotPasswordRequestEntity forgotPasswordRequestEntity) async {
    try {
      ForgotPasswordRequestModel? forgotPasswordRequestModel =
          ForgotPasswordRequestModel.fromJson(
              forgotPasswordRequestEntity.toJson());

      // send request
      final bool isEmailSent = await iForgotPasswordService
          .sendForgotPasswordRequest(forgotPasswordRequestModel);

      debugPrint(
          'ForgotPasswordRepositoryImpl | sendForgotPasswordRequest | isEmailSent: $isEmailSent');

      if (isEmailSent) {
        return Right<IFailure, bool>(isEmailSent);
      }
      return const Left<IFailure, bool>(
          InputFailure(InputFailureType.requiredDataNotFound));
    } catch (e) {
      debugPrint(
          'ForgotPasswordRepositoryImpl | sendForgotPasswordRequest | error: $e');
      return const Left<IFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }
}
