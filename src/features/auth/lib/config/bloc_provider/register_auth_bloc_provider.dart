import 'package:auth/auth.dart';
import 'package:auth/config/bloc_provider/register_auth_input_bloc_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:provider/single_child_widget.dart';

import 'register_firebase_auth_bloc_provider.dart';

// ---- Auth ------
late LoginRxBloc _loginRxBloc;
late SignUpBloc _signUpBloc;
late LogoutCubit _logoutCubit;
late ForgetPasswordCubit _forgetPasswordCubit;
late PasswordChangerBloc _resetPasswordBloc;

void initAuthBlocProvider() {
  // ---- Auth Init ------

  initFirebaseAuthBlocProvider();

  initAuthInputBlocProvider();

  _loginRxBloc = sl<LoginRxBloc>();
  _signUpBloc = sl<SignUpBloc>();
  _forgetPasswordCubit = sl<ForgetPasswordCubit>();
  _resetPasswordBloc = sl<PasswordChangerBloc>();
  _logoutCubit = sl<LogoutCubit>();
}

void disposeAuthBlocProvider() {
  // ---- Auth Dispose ------

  disposeFirebaseAuthBlocProvider();

  disposeAuthInputBlocProvider();

  _loginRxBloc.close();
  _signUpBloc.close();
  _forgetPasswordCubit.close();
  _resetPasswordBloc.close();
  _logoutCubit.close();
}

List<SingleChildWidget> authBlocProviders = [
  // ---- Auth Bloc Provider ------

  ...firebaseAuthBlocProviders,

  ...authInputBlocProviders,

  // Features
  BlocProvider<LoginRxBloc>(create: (BuildContext context) => _loginRxBloc),
  BlocProvider<SignUpBloc>(create: (BuildContext context) => _signUpBloc),
  BlocProvider<ForgetPasswordCubit>(
      create: (BuildContext context) => _forgetPasswordCubit),
  BlocProvider<PasswordChangerBloc>(
      create: (BuildContext context) => _resetPasswordBloc),
  BlocProvider<LogoutCubit>(create: (BuildContext context) => _logoutCubit),
];
