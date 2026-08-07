import 'package:auth/domain/entities/email_verification_checker_entity.dart';
import 'package:auth/domain/usecases/check_email_has_verified.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/material.dart';
import 'package:i_tdd/i_tdd.dart';

part 'email_verification_checker_state.dart';

class EmailVerificationCheckerCubit
    extends Cubit<EmailVerificationCheckerState> {
  EmailVerificationCheckerCubit({required this.checkEmailHasVerified})
      : super(EmailVerificationCheckerInitial());

  final CheckEmailHasVerified checkEmailHasVerified;

  // check email verification status
  Future<void> checkEmailVerification({required BuildContext context}) async {
    emit(EmailVerificationChecking());
    final Either<IFailure, EmailVerificationCheckerEntity> eitherResponse =
        await checkEmailHasVerified(NoParams());

    eitherResponse.handleReport(
      onFailed: (String message) =>
          emit(EmailVerificationCheckingFailed(message: message)),
      onSuccess: (EmailVerificationCheckerEntity
              emailVerificationCheckerEntity) =>
          // {
          //   final bool isVerified = emailVerificationCheckerEntity.isVerified;
          //   final String? email = emailVerificationCheckerEntity.email;
          //   if (isVerified) {
          //     // context.read<AuthCubit>().checkAuthStatus();
          //     goRoute(routePath: RouterPathConst.rootLandRoute);
          //   } else {
          //     debugPrint('Email not Verified alert dialog was called');
          //
          //     if (email != null) {
          //       AuthAlertDialog.requestToEmailVerify(
          //           email: email, context: context);
          //     }
          //   }
          // },
          emit(EmailVerified(
              emailVerificationCheckerEntity: emailVerificationCheckerEntity)),
    );
  }
}
