part of 'confirm_password_bloc.dart';

abstract class ConfirmPasswordEvent extends Equatable {
  const ConfirmPasswordEvent();
}

class ConfirmPasswordChanged extends ConfirmPasswordEvent {
  final String confirmPassword;

  const ConfirmPasswordChanged({required this.confirmPassword});

  @override
  List<Object> get props => <Object>[confirmPassword];
}
