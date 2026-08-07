part of 'forget_password_bloc.dart';

abstract class ForgotPasswordEvent extends Equatable {
  const ForgotPasswordEvent();
  @override
  List<Object> get props => <Object>[];
}

class ForgotPasswordSubmitted extends ForgotPasswordEvent {}

class ForgotPasswordError extends ForgotPasswordEvent {
  final String message;

  const ForgotPasswordError(this.message);

  @override
  List<Object> get props => <Object>[message];
}
