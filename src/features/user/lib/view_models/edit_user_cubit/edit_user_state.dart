part of 'edit_user_cubit.dart';

class EditUserState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? userId;

  const EditUserState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.userId,
  });

  EditUserState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? userId,
  }) {
    return EditUserState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      userId: userId ?? this.userId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        userId,
      ];
}
