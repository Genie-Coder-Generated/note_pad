import 'dart:async';

import 'package:auth/domain/entities/forgot_password_request_entity.dart';
import 'package:auth/domain/usecases/send_forgot_password_request.dart';
import 'package:auth/view_models/email_bloc/email_bloc.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/cupertino.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:loading_state/loading_state.dart';
import 'package:submission_state/submission_state.dart';
import 'package:app_toast/app_toast.dart';

part 'forget_password_state.dart';

class ForgetPasswordCubit extends Cubit<ForgotPasswordState> {
  final EmailBloc emailBloc;
  final LoadingCubit loadingCubit;
  final SendForgotPasswordRequest sendForgetPasswordRequest;

  ForgetPasswordCubit({
    required this.sendForgetPasswordRequest,
    required this.loadingCubit,
    required this.emailBloc,
  }) : super(const ForgotPasswordState());

  Future<void> forgotPasswordRequest({String? email}) async {
    emit(state.copyWith(formStatus: FormSubmitting()));

    // final String mail = emailBloc.state.email;
    if (email != null) {
      debugPrint(
          'ForgotPasswordCubit Email: $email state: ${emailBloc.state.email}');

      final Either<IFailure, bool> eitherResponse =
          await sendForgetPasswordRequest(
              ForgotPasswordRequestEntity(email: email));

      eitherResponse.handleReport(
          onFailed: (String message) =>
              emit(state.copyWith(formStatus: SubmissionFailed(message))),
          onSuccess: (successReport) =>
              emit(state.copyWith(formStatus: SubmissionSuccess())),
          successMsg:
              "Please! Check Your Email.\n We have sent a email to reset your password");
    } else {
      AppToast.showToast(msg: 'Please! enter your email');
    }
  }
}
