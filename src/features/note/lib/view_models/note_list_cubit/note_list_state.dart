part of 'note_list_cubit.dart';

abstract class NoteListState extends Equatable {
  const NoteListState();
}

class NoteListInitial extends NoteListState {
  @override
  List<Object> get props => [];
}

class NoteListLoading extends NoteListState {
  @override
  List<Object?> get props => [];
}

class NoteListEmpty extends NoteListState {
  @override
  List<Object> get props => [];
}

class NoteListLoaded extends NoteListState {
  final List<NoteEntity> noteList;

  const NoteListLoaded({required this.noteList});

  @override
  List<Object> get props => [noteList];
}

class NoteListLoadingFailed extends NoteListState {
  final String message;

  const NoteListLoadingFailed({required this.message});

  @override
  List<Object> get props => [message];
}
