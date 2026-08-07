part of 'confirm_password_bloc.dart';

abstract class ConfirmPasswordState extends Equatable {
  const ConfirmPasswordState();
}

class ConfirmPasswordInitial extends ConfirmPasswordState {
  @override
  List<Object> get props => [];
}

class ConfirmPasswordLoaded extends ConfirmPasswordState {
  final String confirmPassword;

  const ConfirmPasswordLoaded({required this.confirmPassword});

  @override
  List<Object> get props => [confirmPassword];
}
