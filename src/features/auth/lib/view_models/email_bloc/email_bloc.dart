import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:submission_state/view_models/base_bloc/base_bloc.dart';
import 'package:rxdart/rxdart.dart';
import 'package:i_validator/i_validator.dart';

part 'email_event.dart';
part 'email_state.dart';

class EmailBloc extends Bloc<EmailEvent, EmailState>
    with ValidatorMixin
    implements BaseBloc {
  EmailBloc() : super(const EmailState());

  final BehaviorSubject<String> emailController = BehaviorSubject<String>();
  final TextEditingController emailFieldController = TextEditingController();

  //Set data
  String? onChangedEmail(String? email) {
    debugPrint('EmailBloc | onChangedEmail | Email: $email');
    emailController.sink.add(email ?? '');
    return null;
  }

  // Get data
  Stream<String> get emailStream =>
      emailController.stream.transform(emailValidator);

  @override
  void dispose() {
    emailController.close();
    super.close();
  }
}
