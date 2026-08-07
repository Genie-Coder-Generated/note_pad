import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

part 'otp_timer_state.dart';

class OtpTimerCubit extends Cubit<OtpTimerState> {
  OtpTimerCubit() : super(OtpTimerInitial());

  final int _timerDurationInSeconds = 30; // Duration for which the timer runs
  late int _timeLeftInSeconds; // Time left on the timer
  int sentTimes = 1; // Number of times sms sent

  void startTimer() {
    _timeLeftInSeconds = _timerDurationInSeconds * sentTimes++;
    emit(OtpTimerRunning(_timeLeftInSeconds));
    _startCountdown();
  }

  void _startCountdown() {
    Future.delayed(const Duration(seconds: 1), () {
      if (_timeLeftInSeconds > 0) {
        _timeLeftInSeconds--;
        emit(OtpTimerRunning(_timeLeftInSeconds));

        debugPrint(
            'OtpTimerCubit | _startCountdown | _timeLeftInSeconds: $_timeLeftInSeconds state timeLeftInSeconds: ${(state as OtpTimerRunning).timeLeftInSeconds}');
        _startCountdown();
      } else {
        emit(OtpTimerStop());
      }
    });
  }
}
