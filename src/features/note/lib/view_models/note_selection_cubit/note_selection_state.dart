part of 'note_selection_cubit.dart';

abstract class NoteSelectionState extends Equatable {
  const NoteSelectionState();
}

class NoteSelectInitial extends NoteSelectionState {
  @override
  List<Object> get props => [];
}

class NoteSelected extends NoteSelectionState {
  final NoteEntity noteEntity;

  const NoteSelected(this.noteEntity);

  @override
  List<Object> get props => [noteEntity];
}

class NoteUnSelect extends NoteSelectionState {
  @override
  List<Object> get props => [];
}
