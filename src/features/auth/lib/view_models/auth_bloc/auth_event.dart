part of 'auth_bloc.dart';

@immutable
abstract class AuthEvent extends Equatable {}

class AuthCheckRequested extends AuthEvent {
  @override
  List<Object?> get props => [];
}

class SignedOut extends AuthEvent {
  @override
  List<Object?> get props => [];
}
