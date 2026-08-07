import 'dart:async';

import 'package:auth/auth.dart';
import 'package:auth/domain/entities/sign_up_entity.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:loading_state/loading_state.dart';
import 'package:submission_state/submission_state.dart';
import 'package:rxdart/rxdart.dart';

part 'sign_up_event.dart';
part 'sign_up_state.dart';

class SignUpBloc extends Bloc<SignUpEvent, SignUpState> {
  final NameBloc nameBloc;
  final EmailBloc emailBloc;
  final PasswordBloc passwordBloc;
  final ConfirmPasswordBloc confirmPasswordBloc;
  final LoadingCubit loadingCubit;

  final SignUpAccount signUpAccount;

  SignUpBloc({
    required this.nameBloc,
    required this.emailBloc,
    required this.passwordBloc,
    required this.confirmPasswordBloc,
    required this.loadingCubit,
    required this.signUpAccount,
  }) : super(SignUpState()) {
    on<SignUpSubmitted>((event, emit) async {
      await _onSignUpSubmitted(emit);
    });
  }

  // // Get data
  Stream<String> get nameStream => nameBloc.nameStream;

  Stream<String> get emailStream => emailBloc.emailStream;

  //
  Stream<String> get passwordStream => passwordBloc.passwordStream;

  Stream<String> get confirmPasswordStream =>
      confirmPasswordBloc.confirmPasswordStream;

  Stream<bool> get submitCheck => Rx.combineLatest4(
      nameStream,
      emailStream,
      passwordStream,
      confirmPasswordStream,
      (String? name, String? email, String? password,
              String? confirmPassword) =>
          (name?.isNotEmpty ?? false) &&
          (email?.isNotEmpty ?? false) &&
          (password?.isNotEmpty ?? false) &&
          (confirmPassword?.isNotEmpty ?? false));

  // submit signIn form
  Future<void> _onSignUpSubmitted(Emitter<SignUpState> emit) async {
    String name = nameBloc.nameController.value;
    String email = emailBloc.emailController.value;
    String password = passwordBloc.passwordController.value;
    String confirmPassword =
        confirmPasswordBloc.confirmPasswordController.value;

    debugPrint(
        'SignUp info: name: $name, email: $email,  password: $password, confirmPassword: $confirmPassword');

    // Submit login
    final Either<IFailure, CurrentUserEntity> eitherResponse =
        await signUpAccount(
      SignUpEntity(name: name, email: email, password: password),
    );

    // check Sign Up Report
    eitherResponse.handleReport(
      onFailed: (String message) =>
          emit(state.copyWith(formStatus: SubmissionFailed(message))),
      onSuccess: (successReport) =>
          emit(state.copyWith(formStatus: SubmissionSuccess())),
      successMsg: "Your Account Created Successfully!",
    );
  }

  void clearSignUpFields() {
    nameBloc.nameFieldController.clear();
    emailBloc.emailFieldController.clear();
    passwordBloc.passwordFieldController.clear();
    confirmPasswordBloc.confirmPasswordFieldController.clear();
  }
}
