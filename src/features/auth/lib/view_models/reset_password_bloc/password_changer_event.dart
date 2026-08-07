part of 'password_changer_bloc.dart';

abstract class ResetPasswordEvent extends Equatable {
  const ResetPasswordEvent();
  @override
  List<Object> get props => <Object>[];
}

class ResetPasswordSubmitted extends ResetPasswordEvent {}

class ResetPasswordError extends ResetPasswordEvent {
  final String message;

  const ResetPasswordError(this.message);

  @override
  List<Object> get props => <Object>[message];
}
