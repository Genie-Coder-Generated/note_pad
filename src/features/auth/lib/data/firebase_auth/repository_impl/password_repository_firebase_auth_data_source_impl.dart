import 'package:auth/auth.dart';
import 'package:auth/domain/entities/password_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:auth/domain/repositories/i_repositories/i_password_repository.dart';

class PasswordRepositoryFirebaseAuthDataSourceImpl extends IPasswordRepository {
  final IPasswordService iPasswordService;

  PasswordRepositoryFirebaseAuthDataSourceImpl(
      {required this.iPasswordService});

  @override
  Future<Either<IFailure, bool>> changePassword(
      PasswordEntity passwordEntity) async {
    try {
      final String? newPassword = passwordEntity.newPassword;
      final String? oldPassword = passwordEntity.oldPassword;
      final String? email = passwordEntity.email;
      bool isChanged = false;

      if (newPassword == null) {
        return const Left<InputFailure, bool>(
            InputFailure(InputFailureType.requiredDataNotFound));
      }

      if (oldPassword == null) {
        isChanged = await iPasswordService.changePassword(newPassword);
      } else {
        isChanged = await iPasswordService.changePasswordWithOldPassword(
            oldPassword: oldPassword, newPassword: newPassword, email: email);
      }

      return Right<IFailure, bool>(isChanged);
    } catch (e) {
      debugPrint(
          'AuthAccountRepositoryImpl | sendForgotPasswordRequest | error: $e');
      return const Left<IFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }
}
