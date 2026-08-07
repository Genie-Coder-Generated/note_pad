part of 'note_delete_cubit.dart';

class NoteDeleteState extends Equatable {
  final FormSubmissionState formStatus;

  const NoteDeleteState({this.formStatus = const InitialFormState()});

  NoteDeleteState copyWith({FormSubmissionState? formStatus}) =>
      NoteDeleteState(formStatus: formStatus ?? this.formStatus);

  @override
  List<Object?> get props => [formStatus];
}
