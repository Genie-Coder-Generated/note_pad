import 'package:auth/auth.dart';
import 'package:auth/constants/auth_txt_const.dart';
import 'package:auth/domain/entities/password_entity.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:rxdart/rxdart.dart';
import 'package:app_toast/app_toast.dart';
import 'package:submission_state/submission_state.dart';

part 'password_changer_event.dart';
part 'password_changer_state.dart';

class PasswordChangerBloc extends Bloc<ResetPasswordEvent, ResetPasswordState> {
  final ChangePassword changePassword;
  final PasswordBloc newPasswordBloc;
  final ConfirmPasswordBloc confirmPasswordBloc;
  final PasswordBloc oldPasswordBloc;
  final EmailBloc emailBloc;

  PasswordChangerBloc({
    required this.newPasswordBloc,
    required this.confirmPasswordBloc,
    required this.oldPasswordBloc,
    required this.changePassword,
    required this.emailBloc,
  }) : super(ResetPasswordState()) {
    on<ResetPasswordSubmitted>((event, emit) async {
      await _onResetPasswordSubmitted(emit);
    });
  }

  Stream<String> get newPasswordStream => newPasswordBloc.passwordStream;

  Stream<String> get oldPasswordStream => oldPasswordBloc.passwordStream;

  Stream<String> get emailStream => emailBloc.emailStream;

  Stream<String> get confirmPasswordStream =>
      confirmPasswordBloc.confirmPasswordStream;

  Stream<bool> get validatePasswordForm => Rx.combineLatest2(
      newPasswordStream,
      confirmPasswordStream,
      (String newPassword, String confirmPassword) =>
          newPassword == confirmPassword);

  Stream<bool> get validatePasswordFormWithOldPassword => Rx.combineLatest3(
      newPasswordStream,
      confirmPasswordStream,
      oldPasswordStream,
      (String newPassword, String confirmPassword, String oldPassword) =>
          newPassword == confirmPassword && oldPassword.isNotEmpty);

  // submit signIn form
  Future<void> _onResetPasswordSubmitted(
      Emitter<ResetPasswordState> emit) async {
    String oldPassword = oldPasswordBloc.passwordController.value;
    String newPassword = newPasswordBloc.passwordController.value;
    String confirmPassword =
        confirmPasswordBloc.confirmPasswordController.value;
    String email = emailBloc.emailController.value;

    debugPrint(
        'Reset Password info: newPassword: $newPassword, confirmPassword: $confirmPassword');

    // Submit Reset Password
    if (newPassword == confirmPassword) {
      final Either<IFailure, bool> eitherResponse = await changePassword(
        PasswordEntity(
            oldPassword: oldPassword,
            newPassword: newPassword,
            confirmPassword: confirmPassword,
            email: email),
      );

      eitherResponse.handleReport(
          onFailed: (message) =>
              emit(state.copyWith(formStatus: SubmissionFailed(message))),
          onSuccess: (bool isRequestSent) =>
              emit(state.copyWith(formStatus: SubmissionSuccess())),
          successMsg:
              "Please! Check your Email. \n We have sent a reset password link");

      // check Sign Up Report
    } else {
      AppToast.showToast(msg: AuthTxtConst.plzConfirmYourPassword);
    }
  }
}
