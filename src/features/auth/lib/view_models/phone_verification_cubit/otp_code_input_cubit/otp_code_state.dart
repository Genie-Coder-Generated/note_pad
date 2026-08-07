part of 'otp_code_cubit.dart';

abstract class OtpCodeState extends Equatable {
  const OtpCodeState();
}

class OtpCodeInitial extends OtpCodeState {
  @override
  List<Object> get props => [];
}

class OtpCodeValid extends OtpCodeState {
  final String otpCode;

  const OtpCodeValid({required this.otpCode});

  @override
  List<Object?> get props => [otpCode];
}

class OtpCodeInvalid extends OtpCodeState {
  final String message;

  const OtpCodeInvalid({required this.message});

  @override
  List<Object?> get props => [message];
}
