part of 'forget_password_bloc.dart';

class ForgotPasswordState {
  final String email;
  final FormSubmissionState formStatus;

  const ForgotPasswordState({
    this.email = '',
    this.formStatus = const InitialFormState(),
  });

  ForgotPasswordState copyWith({
    String? name,
    String? email,
    String? password,
    String? confirm,
    FormSubmissionState? formStatus,
  }) {
    return ForgotPasswordState(
      email: email ?? this.email,
      formStatus: formStatus ?? this.formStatus,
    );
  }
}
