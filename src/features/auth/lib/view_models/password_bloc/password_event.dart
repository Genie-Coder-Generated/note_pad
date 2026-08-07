part of 'password_bloc.dart';

abstract class PasswordEvent extends Equatable {
  const PasswordEvent();
}

class PasswordChanged extends PasswordEvent {
  final String password;

  const PasswordChanged({required this.password});

  @override
  List<Object> get props => <Object>[password];
}
