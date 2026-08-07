part of 'auth_cubit.dart';

abstract class AuthState extends Equatable {
  @override
  List<Object?> get props => [];
}

class AuthInitial extends AuthState {
  @override
  List<Object> get props => [];
}

class AuthLoading extends AuthState {}

class Authenticated extends AuthState {
  final CurrentUserEntity user;

  Authenticated({required this.user});

  @override
  List<Object> get props => [user];
}

class Unauthenticated extends AuthState {}

class EmailUnverified extends AuthState {}

class PhoneUnverified extends AuthState {}

class AuthLoadingFailure extends AuthState {
  final String message;

  AuthLoadingFailure({required this.message});

  @override
  List<Object?> get props => [message];
}
