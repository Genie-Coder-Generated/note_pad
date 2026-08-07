import 'dart:async';

import 'package:auth/view_models/password_bloc/password_bloc.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:submission_state/view_models/base_bloc/base_bloc.dart';
import 'package:rxdart/rxdart.dart';
import 'package:i_validator/i_validator.dart';

part 'confirm_password_event.dart';
part 'confirm_password_state.dart';

class ConfirmPasswordBloc
    extends Bloc<ConfirmPasswordEvent, ConfirmPasswordState>
    with ValidatorMixin
    implements BaseBloc {
  final PasswordBloc passwordBloc;

  ConfirmPasswordBloc({required this.passwordBloc})
      : super(ConfirmPasswordInitial()) {
    on<ConfirmPasswordChanged>((event, emit) async {
      await _onConfirmPasswordChanged(event, emit);
    });
  }

  Future<void> _onConfirmPasswordChanged(
      ConfirmPasswordChanged event, Emitter<ConfirmPasswordState> emit) async {
    emit(ConfirmPasswordLoaded(confirmPassword: event.confirmPassword));
  }

  // rx dart
  final BehaviorSubject<String> confirmPasswordController =
      BehaviorSubject<String>();

  final TextEditingController confirmPasswordFieldController =
      TextEditingController();

  //Set data
  String? onChangedConfirmPassword(String? confirmPassword) {
    confirmPasswordController.sink.add(confirmPassword ?? '');
    return null;
  }

  // Get data
  Stream<String> get confirmPasswordStream => passwordBloc.passwordStream
      .map((password) =>
          confirmPasswordValidator(password).bind(confirmPasswordController))
      .switchMap((value) => value);

  @override
  void dispose() {
    confirmPasswordController.close();
  }
}
