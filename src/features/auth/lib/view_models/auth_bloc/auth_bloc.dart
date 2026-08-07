import 'dart:async';

import 'package:auth/domain/entities/current_user_entity.dart';
import 'package:auth/domain/usecases/check_auth_state_changes.dart';
import 'package:auth/domain/usecases/get_current_auth_user.dart';
import 'package:auth/domain/usecases/logout_account.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/cupertino.dart';
import 'package:i_tdd/i_tdd.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final GetCurrentAuthUser getCurrentAuthUser;

  final CheckAuthStateChanges checkAuthStateChanges;
  final LogoutAccount logoutAccount;

  AuthBloc(
      {required this.getCurrentAuthUser,
      required this.checkAuthStateChanges,
      required this.logoutAccount})
      : super(AuthInitial()) {
    on<AuthCheckRequested>((event, emit) async {
      await _authCheckRequested(event, emit);
    });
    on<SignedOut>((event, emit) async {
      await _signedOut(event, emit);
    });
  }

  Future<void> _authCheckRequested(
      AuthEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());

    try {
      Option<Stream<CurrentUserEntity?>> currentUserStreamOrVoid =
          checkAuthStateChanges(NoParams());

      currentUserStreamOrVoid.handleStreamData(
          onEmpty: () => Unauthenticated(),
          onSuccess: (currentUser) => currentUser?.uid != null
              ? Authenticated(currentUser)
              : Unauthenticated());

      // await emit.forEach(checkAuthStateChanges(NoParams()),
      //     onData: (UserEntity? authUser) =>
      //         authUser != null ? Authenticated(authUser) : Unauthenticated());
    } catch (e) {
      debugPrint('AuthBloc | _authCheckRequested |  error: $e');
    }
  }

  // Future<CurrentUserEntity?> _getCurrentAuthUser(
  //     AuthEvent event, Emitter<AuthState> emit) async {
  //    getCurrentAuthUser(NoParams());
  // }

  Future<void> _signedOut(AuthEvent event, Emitter<AuthState> emit) async {
    emit(AuthLoading());
    debugPrint('_signedOut pressed');
    try {
      final Either<IFailure, bool> eitherResponse =
          await logoutAccount(NoParams());

      eitherResponse.handleReport(
          onSuccess: (bool isLogOut) {
            if (isLogOut) {
              return emit(Unauthenticated());
            }
          },
          onFailed: (message) => emit(AuthLoadingFailure(message: message)));
    } catch (e) {
      debugPrint('_signedOut error: $e');
    }
  }
}
