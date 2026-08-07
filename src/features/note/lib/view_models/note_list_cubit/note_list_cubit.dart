import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:note/applications/data/models/note_list_query.dart';
import 'package:note/note.dart';

// ----- Note List Cubit state ------
part 'note_list_state.dart';

// Note List Cubit
class NoteListCubit extends Cubit<NoteListState> {
  NoteListCubit({required this.getStreamAllNotes}) : super(NoteListInitial());

  final GetStreamAllNotes getStreamAllNotes;

  // -------- Load Stream Note List --------
  void loadAllNotes() {
    debugPrint('NoteCubit | loadAllNotes | ');
    getStreamAllNotes.loadStreamData(
      params: NoteListQuery(),
      onLoading: () => emit(NoteListLoading()),
      onEmpty: () => emit(NoteListEmpty()),
      onSuccess: (noteList) => emit(NoteListLoaded(noteList: noteList)),
      onFailed: (message) => emit(NoteListLoadingFailed(message: message)),
    );
  }
}
