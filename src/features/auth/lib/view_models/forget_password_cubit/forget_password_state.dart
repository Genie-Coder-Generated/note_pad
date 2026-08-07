part of 'forget_password_cubit.dart';

class ForgotPasswordState extends Equatable {
  final FormSubmissionState formStatus;

  const ForgotPasswordState({this.formStatus = const InitialFormState()});

  ForgotPasswordState copyWith({
    FormSubmissionState? formStatus,
  }) {
    return ForgotPasswordState(
      formStatus: formStatus ?? this.formStatus,
    );
  }

  @override
  List<Object> get props => [formStatus];
}
