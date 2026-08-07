part of 'user_list_cubit.dart';

abstract class UserListState extends Equatable {
  const UserListState();
}

class UserListInitial extends UserListState {
  @override
  List<Object> get props => [];
}

class UserListLoading extends UserListState {
  @override
  List<Object?> get props => [];
}

class UserListEmpty extends UserListState {
  @override
  List<Object> get props => [];
}

class UserListLoaded extends UserListState {
  final List<UserEntity> userList;

  const UserListLoaded({required this.userList});

  @override
  List<Object> get props => [userList];
}

class UserListLoadingFailed extends UserListState {
  final String message;

  const UserListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
