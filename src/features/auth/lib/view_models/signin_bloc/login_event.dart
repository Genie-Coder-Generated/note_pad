part of 'login_rx_bloc.dart';

@immutable
abstract class LogInEvent extends Equatable {
  const LogInEvent();

  @override
  List<Object> get props => <Object>[];
}

class LoginSubmitted extends LogInEvent {
  // final String email;
  // final String password;
  //
  // const LoginSubmitted({required this.email, required this.password});
  //
  // @override
  // List<Object> get props => <Object>[email, password];
}

class LoginError extends LogInEvent {
  final String message;

  const LoginError(this.message);

  @override
  List<Object> get props => <Object>[message];
}
