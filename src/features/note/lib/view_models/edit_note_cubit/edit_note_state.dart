part of 'edit_note_cubit.dart';

class EditNoteState extends Equatable {
  final FormSubmissionState formStatus;
  final bool isUpdate;
  final String? noteId;

  const EditNoteState({
    this.formStatus = const InitialFormState(),
    this.isUpdate = false,
    this.noteId,
  });

  EditNoteState copyWith({
    FormSubmissionState? formStatus,
    bool? isUpdate,
    String? noteId,
  }) {
    return EditNoteState(
      formStatus: formStatus ?? this.formStatus,
      isUpdate: isUpdate ?? this.isUpdate,
      noteId: noteId ?? this.noteId,
    );
  }

  @override
  List<Object?> get props => [
        formStatus,
        isUpdate,
        noteId,
      ];
}
