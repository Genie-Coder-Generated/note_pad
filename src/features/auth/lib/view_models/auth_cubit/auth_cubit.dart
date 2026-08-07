import 'package:auth/auth.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit({required this.checkAuthStateChanges}) : super(AuthInitial());

  final CheckAuthStateChanges checkAuthStateChanges;

  void checkAuthStatus() {
    debugPrint('AuthCubit | checkAuthStatus | ');
    checkAuthStateChanges.loadStreamData(
        onLoading: () => emit(AuthLoading()),
        onEmpty: () => emit(Unauthenticated()),
        onSuccess: (user) {
          debugPrint('AuthCubit | checkAuthStatus | User: ${user.toString()}');
          if (user != null) {
            if (!user.emailVerified) {
              emit(EmailUnverified());
            } else if (user.mobile == null ||
                user.mobile.toString().trim().isEmpty) {
              emit(PhoneUnverified());
            } else {
              debugPrint('AuthCubit | checkAuthStatus | state: Authenticated');
              emit(Authenticated(user: user));
            }
          } else {
            emit(Unauthenticated());
          }
        },
        onFailed: (String message) =>
            emit(AuthLoadingFailure(message: message)),
        params: NoParams());
  }
}
