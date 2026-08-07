part of 'password_changer_bloc.dart';

class ResetPasswordState {
  final String newPassword;
  final String confirmPassword;
  final FormSubmissionState formStatus;

  ResetPasswordState({
    this.newPassword = '',
    this.confirmPassword = '',
    this.formStatus = const InitialFormState(),
  });

  ResetPasswordState copyWith({
    String? newPassword,
    String? confirmPassword,
    FormSubmissionState? formStatus,
  }) {
    return ResetPasswordState(
      newPassword: newPassword ?? this.newPassword,
      confirmPassword: confirmPassword ?? this.confirmPassword,
      formStatus: formStatus ?? this.formStatus,
    );
  }
}
