part of 'sign_up_bloc.dart';

class SignUpState {
  final String name;
  final String email;
  final String password;
  final String confirmPassword;
  final FormSubmissionState formStatus;

  // bool get isValidEmail => EmailValidator(email).validate() == null;

  // bool get isValidPassword => PasswordValidator(password).validate() == null;

  // bool get isValidForm => isValidEmail && isValidPassword;

  SignUpState({
    this.name = '',
    this.email = '',
    this.password = '',
    this.confirmPassword = '',
    this.formStatus = const InitialFormState(),
  });

  SignUpState copyWith({
    String? name,
    String? email,
    String? password,
    String? confirmPassword,
    FormSubmissionState? formStatus,
  }) {
    return SignUpState(
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      formStatus: formStatus ?? this.formStatus,
    );
  }
}
