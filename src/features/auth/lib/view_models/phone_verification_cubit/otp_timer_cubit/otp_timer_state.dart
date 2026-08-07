part of 'otp_timer_cubit.dart';

abstract class OtpTimerState extends Equatable {
  const OtpTimerState();
}

class OtpTimerInitial extends OtpTimerState {
  @override
  List<Object> get props => [];
}

class OtpTimerRunning extends OtpTimerState {
  final int timeLeftInSeconds;

  const OtpTimerRunning(this.timeLeftInSeconds);

  @override
  List<Object?> get props => [timeLeftInSeconds];
}

class OtpTimerStop extends OtpTimerState {
  @override
  List<Object?> get props => [];
}
