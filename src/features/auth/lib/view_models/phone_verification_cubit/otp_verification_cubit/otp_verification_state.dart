part of 'otp_verification_cubit.dart';

abstract class OtpVerificationState extends Equatable {
  const OtpVerificationState();
}

class OtpVerificationInitial extends OtpVerificationState {
  @override
  List<Object> get props => [];
}

class OtpVerificationSubmitted extends OtpVerificationState {
  @override
  List<Object> get props => [];
}

class OtpVerificationSuccess extends OtpVerificationState {
  @override
  List<Object> get props => [];
}

class OtpVerificationProcessing extends OtpVerificationState {
  @override
  List<Object?> get props => [];
}

class OtpVerificationFailed extends OtpVerificationState {
  final String message;

  const OtpVerificationFailed({required this.message});

  @override
  List<Object> get props => [message];
}
