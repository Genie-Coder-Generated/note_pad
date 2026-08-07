import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:note/note.dart';
import 'package:note/utils/search_notes.dart';

part 'note_search_state.dart';

class NoteSearchCubit extends Cubit<NoteSearchState> {
  NoteSearchCubit({required this.noteListCubit}) : super(NoteSearchInitial());

  final NoteListCubit noteListCubit;

  Future<void> filterNotes(final String? txt) async {
    final String? query = txt?.trim();
    debugPrint('NoteSearchCubit | filterNotes | query: $query');

    // Check if the Note list is available in the NoteListLoaded state
    if (noteListCubit.state is NoteListLoaded) {
      final List<NoteEntity> allNotes =
          (noteListCubit.state as NoteListLoaded).noteList;

      // Perform the search
      final noteSearchList = searchNotes(allNotes: allNotes, query: query);

      emit(NoteSearchListLoaded(noteSearchList: noteSearchList));
    }
  }
}
