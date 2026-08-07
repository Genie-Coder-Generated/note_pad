part of 'email_verification_link_cubit.dart';

abstract class EmailVerificationLinkState extends Equatable {
  const EmailVerificationLinkState();

  @override
  List<Object> get props => [];
}

class EmailVerificationLinkInitial extends EmailVerificationLinkState {
  @override
  List<Object> get props => [];
}

class EmailVerificationLinkSending extends EmailVerificationLinkState {}

class EmailVerificationLinkSent extends EmailVerificationLinkState {
  final bool isSent;

  const EmailVerificationLinkSent({required this.isSent});

  @override
  List<Object> get props => [isSent];
}

class EmailVerificationLinkSendingFailed extends EmailVerificationLinkState {
  final String message;

  const EmailVerificationLinkSendingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
