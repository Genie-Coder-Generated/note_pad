import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:note/applications/data/models/note_form_data.dart';
import 'package:note/applications/data/models/note_delete_data.dart';
import 'package:note/applications/data/models/note_list_query.dart';
import 'package:note/applications/data/models/note_query.dart';

import '../../entities/note_entity.dart';

abstract class INoteRepository {
  Future<Either<IFailure, String>> saveNote(NoteFormData noteFormData);
  Future<Either<IFailure, bool>> updateNote(NoteFormData noteFormData);
  Future<Either<IFailure, bool>> deleteNote(NoteDeleteData noteDeleteData);
  Future<Either<IFailure, NoteEntity>> getNote(NoteQuery noteQuery);

  Option<Stream<List<NoteEntity>>> getStreamAllNotes(
      NoteListQuery noteListQuery);
}
