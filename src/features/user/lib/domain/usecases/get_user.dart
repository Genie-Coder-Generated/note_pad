import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:user/domain/entities/user_entity.dart';
import 'package:user/domain/repositories/i_repositories/i_user_repository.dart';
import 'package:user/applications/data/models/user_query.dart';

class GetUser implements IEitherUseCase<UserEntity, UserQuery> {
  final IUserRepository _iUserRepository;

  GetUser(this._iUserRepository);

  @override
  Future<Either<IFailure, UserEntity>> call(UserQuery params) async =>
      _iUserRepository.getUser(params);
}
