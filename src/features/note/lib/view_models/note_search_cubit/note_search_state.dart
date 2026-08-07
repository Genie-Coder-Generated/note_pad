part of 'note_search_cubit.dart';

abstract class NoteSearchState extends Equatable {
  const NoteSearchState();
}

class NoteSearchInitial extends NoteSearchState {
  @override
  List<Object> get props => [];
}

class NoteSearchListLoaded extends NoteSearchState {
  final List<NoteEntity> noteSearchList;

  const NoteSearchListLoaded({required this.noteSearchList});

  @override
  List<Object> get props => [noteSearchList];
}
