part of 'save_note_list_cubit.dart';

abstract class SaveNoteListState extends Equatable {
  const SaveNoteListState();
}

class SaveNoteListInitial extends SaveNoteListState {
  @override
  List<Object> get props => [];
}

class NoteSaving extends SaveNoteListState {
  @override
  List<Object?> get props => [];
}

class NoteSaved extends SaveNoteListState {
  final String? noteId;

  const NoteSaved({this.noteId});
  @override
  List<Object?> get props => [noteId];
}

class NoteListSaving extends SaveNoteListState {
  @override
  List<Object?> get props => [];
}

class NoteListSaved extends SaveNoteListState {
  @override
  List<Object?> get props => [];
}

class NoteSavingFailed extends SaveNoteListState {
  final String message;

  const NoteSavingFailed({required this.message});
  @override
  List<Object> get props => [message];
}

class NoteSubmissionFailed extends SaveNoteListState {
  final String message;

  const NoteSubmissionFailed({required this.message});
  @override
  List<Object> get props => [message];
}
