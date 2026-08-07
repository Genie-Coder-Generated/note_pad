import 'dart:async';

import 'package:auth/domain/entities/current_user_entity.dart';
import 'package:auth/domain/entities/login_entity.dart';
import 'package:auth/domain/usecases/sign_in_account.dart';
import 'package:auth/view_models/email_bloc/email_bloc.dart';
import 'package:auth/view_models/password_bloc/password_bloc.dart';
import 'package:auth/view_models/signin_bloc/login_state.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:loading_state/loading_state.dart';
import 'package:submission_state/submission_state.dart';
import 'package:rxdart/rxdart.dart';
import 'package:i_validator/i_validator.dart';
import 'package:drawer/view_models/current_user_hydrated_cubit.dart';

part 'login_event.dart';

class LoginRxBloc extends Bloc<LogInEvent, LogInState> with ValidatorMixin {
  final SignInAccount signInAccount;
  final LoadingCubit loadingCubit;

  final EmailBloc emailBloc;
  final PasswordBloc passwordBloc;

  final CurrentUserHydratedCubit currentUserHydratedCubit;

  LoginRxBloc({
    required this.signInAccount,
    required this.loadingCubit,
    required this.emailBloc,
    required this.passwordBloc,
    required this.currentUserHydratedCubit,
  }) : super(LogInState()) {
    on<LoginSubmitted>((event, emit) async {
      await _onSignInSubmitted(emit);
    });
  }

  // // Get data
  Stream<String> get email => emailBloc.emailStream;

  //
  Stream<String> get password => passwordBloc.passwordStream;

  Stream<bool> get submitCheck =>
      Rx.combineLatest2(email, password, (Object? e, Object? p) => true);

  // submit signIn form
  Future<void> _onSignInSubmitted(Emitter<LogInState> emit) async {
    String email = emailBloc.emailController.value;
    String password = passwordBloc.passwordController.value;

    debugPrint('SignIn info: email: $email password: $password');

    // Submit login
    final Either<IFailure, CurrentUserEntity> eitherResponse =
        await signInAccount(
      LoginEntity(email: email, password: password),
    );

    eitherResponse.handleReport(
      onFailed: (message) =>
          emit(state.copyWith(formStatus: SubmissionFailed(message))),
      successMsg: "SignIn Successfully!",
      onSuccess: (CurrentUserEntity? currentUserEntity) {
        final String? uid = currentUserEntity?.uid;
        if (uid != null) {
          debugPrint('Sign in Successfully!');
          // save current user data to display on drawer or user profile
          // currentUserHydratedCubit.updateUser(currentUserEntity);

          emit(state.copyWith(formStatus: SubmissionSuccess()));
        }
      },
    );
  }

  void clearSignInFields() {
    emailBloc.emailFieldController.clear();
    passwordBloc.passwordFieldController.clear();
  }

  void submit() {
    debugPrint(
        "Email: ${emailBloc.emailController.value}, Password: ${passwordBloc.passwordController.value}");
  }
}
