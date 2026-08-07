part of 'save_user_list_cubit.dart';

abstract class SaveUserListState extends Equatable {
  const SaveUserListState();
}

class SaveUserListInitial extends SaveUserListState {
  @override
  List<Object> get props => [];
}

class UserSaving extends SaveUserListState {
  @override
  List<Object?> get props => [];
}

class UserSaved extends SaveUserListState {
  final String? userId;

  const UserSaved({this.userId});
  @override
  List<Object?> get props => [userId];
}

class UserListSaving extends SaveUserListState {
  @override
  List<Object?> get props => [];
}

class UserListSaved extends SaveUserListState {
  @override
  List<Object?> get props => [];
}

class UserSavingFailed extends SaveUserListState {
  final String message;

  const UserSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class UserSubmissionFailed extends SaveUserListState {
  final String message;

  const UserSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
