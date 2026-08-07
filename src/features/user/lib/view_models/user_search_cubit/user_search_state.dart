part of 'user_search_cubit.dart';

abstract class UserSearchState extends Equatable {
  const UserSearchState();
}

class UserSearchInitial extends UserSearchState {
  @override
  List<Object> get props => [];
}

class UserSearchListLoaded extends UserSearchState {
  final List<UserEntity> userSearchList;

  const UserSearchListLoaded({required this.userSearchList});

  @override
  List<Object> get props => [userSearchList];
}
