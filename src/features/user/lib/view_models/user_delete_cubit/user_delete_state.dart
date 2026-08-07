part of 'user_delete_cubit.dart';

class UserDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const UserDeleteState({this.formStatus = const InitialFormState()});

  UserDeleteState copyWith({FormSubmissionState? formStatus}) =>
      UserDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
