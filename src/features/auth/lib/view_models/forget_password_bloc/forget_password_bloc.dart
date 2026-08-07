import 'package:auth/domain/entities/forgot_password_request_entity.dart';
import 'package:auth/domain/usecases/send_forgot_password_request.dart';
import 'package:auth/view_models/email_bloc/email_bloc.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:submission_state/submission_state.dart';

part 'forget_password_event.dart';
part 'forget_password_state.dart';

class ForgotPasswordBloc
    extends Bloc<ForgotPasswordEvent, ForgotPasswordState> {
  final EmailBloc emailBloc;
  final SendForgotPasswordRequest sendForgotPasswordRequest;

  ForgotPasswordBloc(
      {required this.emailBloc, required this.sendForgotPasswordRequest})
      : super(const ForgotPasswordState()) {
    on<ForgotPasswordSubmitted>((event, emit) async {
      await _onForgotPasswordSubmitted(emit);
    });
  }

  Stream<String> get emailStream => emailBloc.emailStream;

  // submit signIn form
  Future<void> _onForgotPasswordSubmitted(
      Emitter<ForgotPasswordState> emit) async {
    String email = emailBloc.emailController.value;

    debugPrint('ForgotPassword info: email: $email');

    // Submit login
    final Either<IFailure, bool> eitherResponse =
        await sendForgotPasswordRequest(
            ForgotPasswordRequestEntity(email: email));

    eitherResponse.handleReport(
        onFailed: (String message) =>
            emit(state.copyWith(formStatus: SubmissionFailed(message))),
        onSuccess: (successReport) =>
            emit(state.copyWith(formStatus: SubmissionSuccess())),
        successMsg:
            "Please! Check Your Email.\n We have sent a email to reset your password");
  }
}
