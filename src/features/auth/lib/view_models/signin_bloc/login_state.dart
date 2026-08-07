import 'package:submission_state/submission_state.dart';

class LogInState {
  final String email;

  // bool get isValidEmail => EmailValidator(email).validate() == null;

  final String password;

  // bool get isValidPassword => PasswordValidator(password).validate() == null;

  // bool get isValidForm => isValidEmail && isValidPassword;

  final FormSubmissionState formStatus;

  LogInState({
    this.email = '',
    this.password = '',
    this.formStatus = const InitialFormState(),
  });

  LogInState copyWith({
    String? email,
    String? password,
    FormSubmissionState? formStatus,
  }) {
    return LogInState(
      email: email ?? this.email,
      password: password ?? this.password,
      formStatus: formStatus ?? this.formStatus,
    );
  }
}
