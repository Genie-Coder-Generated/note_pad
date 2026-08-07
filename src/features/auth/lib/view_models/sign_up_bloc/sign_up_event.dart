part of 'sign_up_bloc.dart';

abstract class SignUpEvent extends Equatable {
  const SignUpEvent();

  @override
  List<Object> get props => <Object>[];
}

class SignUpSubmitted extends SignUpEvent {}

class SignUpError extends SignUpEvent {
  final String message;

  const SignUpError(this.message);

  @override
  List<Object> get props => <Object>[message];
}
