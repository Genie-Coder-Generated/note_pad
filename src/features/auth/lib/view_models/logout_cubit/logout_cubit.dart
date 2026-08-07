import 'dart:io';

import 'package:auth/domain/usecases/logout_account.dart';
import 'package:auth/utils/nuclear_reset_di.dart';
import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';

part 'logout_state.dart';

class LogoutCubit extends Cubit<LogoutState> {
  final LogoutAccount logoutAccount;

  LogoutCubit({required this.logoutAccount}) : super(LogoutInitial());

  Future<void> logout() async {
    try {
      emit(LogoutLoading());
      final Either<IFailure, bool> eitherResponse =
          await logoutAccount(NoParams());

      _checkLogoutReport(eitherResponse);
    } on SocketException catch (e) {
      String message = e.message;
      debugPrint(
          'LogoutCubit | logout | SocketException error: ${e.toString()}');
      emit(LogoutFailed(message: message));
    } catch (e) {
      debugPrint('LogoutCubit | logout | error: ${e.toString()}');
      emit(const LogoutFailed(message: 'Ops! Something wrong'));
    }
  }

 void _checkLogoutReport(final Either<IFailure, bool> eitherResponse) {
    // check checkLogoutReport
    eitherResponse.fold((IFailure l) {
      final String message = mapFailureToMessage(l);
      debugPrint('LogoutCubit | _checkLogoutReport | \n error: $message');
      emit(LogoutFailed(message: message));
    },
     (bool isLogOuted) async {
      debugPrint('LogoutCubit | _checkLogoutReport | report:  $isLogOuted');

        //// Clear local session
        // await authRepository.clearLocalSession();

        // Reset GetIt / DI
        await nuclearResetDI();
        // authHydratedCubit.unAuthenticated();

      emit(LogoutSuccess());

      // todo! add authPageRoute path constant
      // pushNamedAndRemoveUntil(loginPageRoute);
    });
  }
}