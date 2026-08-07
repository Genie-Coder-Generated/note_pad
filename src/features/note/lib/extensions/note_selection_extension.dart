import 'package:note/domain/entities/note_entity.dart';
import 'package:note/view_models/note_selection_cubit/note_selection_cubit.dart';

extension NoteSelectionExtension on NoteSelectionCubit {
  NoteEntity? get selectedNote {
    final state = this.state;
    return state is NoteSelected ? state.noteEntity : null;
  }
}
