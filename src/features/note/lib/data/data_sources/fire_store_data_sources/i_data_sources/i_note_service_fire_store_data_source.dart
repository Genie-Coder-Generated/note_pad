import 'package:note/data/models/note_model.dart';
import 'package:note/domain/entities/note_entity.dart';

abstract class INoteServiceFireStoreDataSource {
  Future<String?> saveNote({
    required NoteModel note,
    required String userId,
  });

  Future<bool> updateNote({
    required NoteModel note,
    required String userId,
  });

  Future<bool> deleteNote({
    required String noteId,
    required String userId,
  });

  Future<NoteEntity?> getNote({
    required String noteId,
    required String userId,
  });

  Stream<List<NoteEntity>>? getStreamAllNotes({
    required String userId,
  });
}
