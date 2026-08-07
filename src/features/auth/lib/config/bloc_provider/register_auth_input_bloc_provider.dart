import 'package:auth/auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:provider/single_child_widget.dart';

// ---- Auth ------
late NameBloc _nameBloc;
late EmailBloc _emailBloc;
late PasswordBloc _passwordBloc;
late ConfirmPasswordBloc _confirmPasswordBloc;

void initAuthInputBlocProvider() {
  // ---- Auth Input Init ------
  _nameBloc = sl<NameBloc>();
  _emailBloc = sl<EmailBloc>();

  _passwordBloc = sl<PasswordBloc>();
  _confirmPasswordBloc = sl<ConfirmPasswordBloc>();
}

void disposeAuthInputBlocProvider() {
  // ---- Auth Dispose ------
  _nameBloc.close();
  _emailBloc.close();
  _passwordBloc.close();
  _confirmPasswordBloc.close();
}

List<SingleChildWidget> authInputBlocProviders = [
  BlocProvider<NameBloc>.value(value: _nameBloc),
  BlocProvider<EmailBloc>.value(value: _emailBloc),
  BlocProvider<PasswordBloc>.value(value: _passwordBloc),
  BlocProvider<ConfirmPasswordBloc>.value(value: _confirmPasswordBloc),
];
