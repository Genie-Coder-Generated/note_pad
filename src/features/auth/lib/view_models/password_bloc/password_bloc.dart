import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:submission_state/view_models/base_bloc/base_bloc.dart';
import 'package:rxdart/rxdart.dart';
import 'package:i_validator/i_validator.dart';

part 'password_event.dart';
part 'password_state.dart';

class PasswordBloc extends Bloc<PasswordEvent, PasswordState>
    with ValidatorMixin
    implements BaseBloc {
  PasswordBloc() : super(const PasswordState());

  // rx dart
  final BehaviorSubject<String> passwordController = BehaviorSubject<String>();
  final TextEditingController passwordFieldController = TextEditingController();

  //Set data
  String? onChangedPassword(String? password) {
    debugPrint('PasswordBloc | onChangedPassword | Password: $password');
    passwordController.sink.add(password ?? '');
    return null;
  }

  // Get data
  Stream<String> get passwordStream =>
      passwordController.stream.transform(passwordValidator);

  @override
  void dispose() {
    passwordController.close();
  }
}
