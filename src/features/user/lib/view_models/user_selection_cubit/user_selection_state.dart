part of 'user_selection_cubit.dart';

abstract class UserSelectionState extends Equatable {
  const UserSelectionState();
}

class UserSelectInitial extends UserSelectionState {
  @override
  List<Object> get props => [];
}

class UserSelected extends UserSelectionState {
  final UserEntity userEntity;

  const UserSelected(this.userEntity);

  @override
  List<Object> get props => [userEntity];
}

class UserUnSelect extends UserSelectionState {
  @override
  List<Object> get props => [];
}
