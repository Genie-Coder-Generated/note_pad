import 'package:auth/auth.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

import 'register_auth_get_it_di_firebase_auth_data_source.dart';

void registerAuthGetItDI() {
  /// -----------------Auth------------------

  // Firebase Auth Provider
  registerAuthGetItDIFirebaseAuthDataSource();

  /// Use Cases
  sl.registerLazySingleton<SignInAccount>(() => SignInAccount(sl()));
  sl.registerLazySingleton<SignUpAccount>(() => SignUpAccount(sl()));
  sl.registerLazySingleton<LogoutAccount>(() => LogoutAccount(sl()));
  sl.registerLazySingleton<SendForgotPasswordRequest>(
      () => SendForgotPasswordRequest(sl()));
  sl.registerLazySingleton<ChangePassword>(() => ChangePassword(sl()));

  /// View-Models
  sl.registerLazySingleton(() => NameBloc());
  sl.registerLazySingleton(() => EmailBloc());
  sl.registerLazySingleton(() => PasswordBloc());
  sl.registerLazySingleton(() => ConfirmPasswordBloc(passwordBloc: sl()));

  sl.registerFactory(() => LoginRxBloc(
        signInAccount: sl(),
        loadingCubit: sl(),
        emailBloc: sl(),
        passwordBloc: sl(),
        currentUserHydratedCubit: sl(),
      ));

  sl.registerFactory(() => SignUpBloc(
        loadingCubit: sl(),
        emailBloc: sl(),
        nameBloc: sl(),
        passwordBloc: sl(),
        confirmPasswordBloc: sl(),
        signUpAccount: sl(),
      ));

  sl.registerFactory(() => ForgetPasswordCubit(
      loadingCubit: sl(), sendForgetPasswordRequest: sl(), emailBloc: sl()));
  sl.registerLazySingleton(() => PasswordChangerBloc(
        newPasswordBloc: sl(),
        confirmPasswordBloc: sl(),
        changePassword: sl(),
        oldPasswordBloc: sl(),
        emailBloc: sl(),
      ));

  sl.registerFactory(() => LogoutCubit(logoutAccount: sl()));
}
