import 'package:auth/auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:provider/single_child_widget.dart';

// ---- Firebase Auth ------
// late AuthHydratedCubit _authHydratedCubit;
late AuthCubit _authCubit;

// ---- Phone Verification ------
late OtpCodeCubit _otpCodeCubit;
late OtpTimerCubit _otpTimerCubit;
late OtpVerificationCubit _otpVerificationCubit;
late MobileNumberCubit _mobileNumberCubit;
late PhoneVerificationCubit _phoneVerificationCubit;

// ---- Email Verification ------
late EmailVerificationCheckerCubit _emailVerificationCheckerCubit;
late EmailVerificationLinkCubit _emailVerificationLinkCubit;

void initFirebaseAuthBlocProvider() {
  // --- Firebase Auth  Init ------
  // _authHydratedCubit = sl<AuthHydratedCubit>();
  _authCubit = sl<AuthCubit>();
  _otpCodeCubit = sl<OtpCodeCubit>();
  _otpTimerCubit = sl<OtpTimerCubit>();
  _otpVerificationCubit = sl<OtpVerificationCubit>();
  _mobileNumberCubit = sl<MobileNumberCubit>();
  _phoneVerificationCubit = sl<PhoneVerificationCubit>();
  _emailVerificationCheckerCubit = sl<EmailVerificationCheckerCubit>();
  _emailVerificationLinkCubit = sl<EmailVerificationLinkCubit>();
}

void disposeFirebaseAuthBlocProvider() {
  // ---Firebase Auth  Dispose ------
  //  _authHydratedCubit.close();
  _authCubit.close();
  _mobileNumberCubit.close();
  _otpCodeCubit.close();
  _otpTimerCubit.close();
  _otpVerificationCubit.close();
  _phoneVerificationCubit.close();
  _emailVerificationCheckerCubit.close();
  _emailVerificationLinkCubit.close();
}

List<SingleChildWidget> firebaseAuthBlocProviders = [
  // --- Firebase Auth  Bloc Provider ------
  //   BlocProvider<AuthHydratedCubit>(
  //     create: (BuildContext context) => _authHydratedCubit),
  BlocProvider<AuthCubit>.value(value: _authCubit),
  BlocProvider<OtpCodeCubit>.value(value: _otpCodeCubit),
  BlocProvider<OtpVerificationCubit>.value(value: _otpVerificationCubit),
  BlocProvider<OtpTimerCubit>.value(value: _otpTimerCubit),
  BlocProvider<MobileNumberCubit>.value(value: _mobileNumberCubit),
  BlocProvider<PhoneVerificationCubit>.value(value: _phoneVerificationCubit),
  BlocProvider<EmailVerificationCheckerCubit>(
      create: (BuildContext context) => _emailVerificationCheckerCubit),
  BlocProvider<EmailVerificationLinkCubit>(
      create: (BuildContext context) => _emailVerificationLinkCubit),
];