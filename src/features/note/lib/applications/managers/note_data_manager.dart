import 'package:note/applications/data/models/note_delete_data.dart';
import 'package:note/applications/data/models/note_form_data.dart';
import 'package:note/constants/note_txt_const.dart';
import 'package:note/domain/usecases/delete_note.dart';
import 'package:note/domain/usecases/save_note.dart';
import 'package:note/domain/usecases/update_note.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class NoteDataManager {
  final SaveNote saveNote;
  final UpdateNote updateNote;
  final DeleteNote deleteNote;

  NoteDataManager({
    required this.saveNote,
    required this.updateNote,
    required this.deleteNote,
  });

  Future<String?> saveNoteInfo({
    required NoteFormData noteFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveNote(
      noteFormData,
    );

    return eitherResponse.handleReport(
      successMsg: NoteTxtConst.noteSavedSuccessfully,
    );
  }

  Future<void> updateNoteInfo({
    required NoteFormData noteFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateNote(
      noteFormData,
    );

    eitherResponse.handleReport(
      successMsg: NoteTxtConst.noteUpdatedSuccessfully,
    );
  }

  Future<void> deleteNoteInfo({
    required NoteDeleteData noteDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteNote(
      noteDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: NoteTxtConst.noteDeletedSuccessfully,
    );
  }
}
