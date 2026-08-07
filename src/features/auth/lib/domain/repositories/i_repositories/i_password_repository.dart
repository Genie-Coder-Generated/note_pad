import 'package:auth/domain/entities/password_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';

abstract class IPasswordRepository {
  Future<Either<IFailure, bool>> changePassword(PasswordEntity passwordEntity);
}
