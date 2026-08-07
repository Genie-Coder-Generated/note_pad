import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:note/note.dart';
import 'package:note/applications/managers/note_data_manager.dart';
import 'package:note/domain/entities/note_entity.dart';
import 'package:note/applications/data/models/note_form_data.dart';

// Note save list item state
part 'save_note_list_state.dart';

// Start Note Save List Item Cubit from here
class SaveNoteListCubit extends Cubit<SaveNoteListState> {
  SaveNoteListCubit({
    required this.noteDataManager,
  }) : super(SaveNoteListInitial());

  final NoteDataManager noteDataManager;

  Future<void> saveNotes({required List<NoteEntity> notes}) async {
    emit(NoteListSaving());

    for (var noteEntity in notes) {
      emit(NoteSaving());

      final NoteFormData noteFormData = NoteFormData(
        noteEntity: noteEntity,
      );

      noteDataManager.saveNoteInfo(noteFormData: noteFormData);
    }

    emit(NoteListSaved());
  }
}
