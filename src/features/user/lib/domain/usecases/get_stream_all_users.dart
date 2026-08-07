import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:user/domain/entities/user_entity.dart';
import 'package:user/domain/repositories/i_repositories/i_user_repository.dart';
import 'package:user/applications/data/models/user_list_query.dart';

class GetStreamAllUsers
    implements IOptionStreamUseCase<List<UserEntity>, UserListQuery> {
  final IUserRepository _iUserRepository;

  GetStreamAllUsers(this._iUserRepository);

  @override
  Option<Stream<List<UserEntity>>> call(UserListQuery params) =>
      _iUserRepository.getStreamAllUsers(params);
}
