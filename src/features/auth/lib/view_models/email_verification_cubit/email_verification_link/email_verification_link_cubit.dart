import 'package:auth/domain/usecases/send_email_verify_link.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';

part 'email_verification_link_state.dart';

class EmailVerificationLinkCubit extends Cubit<EmailVerificationLinkState> {
  EmailVerificationLinkCubit({required this.sendEmailVerifyLink})
      : super(EmailVerificationLinkInitial());

  final SendEmailVerifyLink sendEmailVerifyLink;

  void sendEmailVerificationLink() async {
    try {
      emit(EmailVerificationLinkSending());

      final Either<IFailure, bool> eitherResponse =
          await sendEmailVerifyLink(NoParams());

      eitherResponse.handleReport(
        onFailed: (String message) =>
            emit(EmailVerificationLinkSendingFailed(message: message)),
        onSuccess: (bool isSent) =>
            emit(EmailVerificationLinkSent(isSent: isSent)),
        successMsg:
            "Please! Check Your Email.\n We have sent a email to verify your Email",
        isDisplayFailedMsg: true,
      );
    } catch (e) {
      debugPrint('EmailVerificationCubit | sendEmailVerification | error: $e');
      emit(const EmailVerificationLinkSendingFailed(
          message: 'Error sending verification email'));
    }
  }
}
