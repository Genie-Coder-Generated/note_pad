import 'package:note/applications/data/models/note_delete_data.dart';
import 'package:note/applications/data/models/note_form_data.dart';
import 'package:note/domain/entities/note_entity.dart';

abstract class INoteDataBuilder {
  /// Builds form data for saving or updating
  NoteFormData? buildFormData({
    required NoteEntity? noteEntity,
  });

  /// Builds delete request data
  NoteDeleteData? buildDeleteData({
    required String? noteId,
  });
}
