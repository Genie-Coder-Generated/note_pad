part of 'email_verification_checker_cubit.dart';

abstract class EmailVerificationCheckerState extends Equatable {
  const EmailVerificationCheckerState();

  @override
  List<Object> get props => [];
}

class EmailVerificationCheckerInitial extends EmailVerificationCheckerState {}

class EmailVerificationChecking extends EmailVerificationCheckerState {}

class EmailVerified extends EmailVerificationCheckerState {
  final EmailVerificationCheckerEntity emailVerificationCheckerEntity;

  const EmailVerified({required this.emailVerificationCheckerEntity});

  @override
  List<Object> get props => [emailVerificationCheckerEntity];
}

class EmailVerificationCheckingFailed extends EmailVerificationCheckerState {
  final String message;

  const EmailVerificationCheckingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
