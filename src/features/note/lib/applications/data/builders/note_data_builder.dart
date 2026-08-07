import 'package:note/applications/data/models/note_delete_data.dart';
import 'package:note/applications/data/models/note_form_data.dart';
import 'package:note/domain/entities/note_entity.dart';

import 'i_builder/i_note_data_builder.dart';

class NoteDataBuilder implements INoteDataBuilder {
  const NoteDataBuilder();

  @override
  NoteFormData? buildFormData({
    required NoteEntity? noteEntity,
  }) {
    if (noteEntity == null) {
      return null;
    }

    return NoteFormData(
      noteEntity: noteEntity,
    );
  }

  @override
  NoteDeleteData? buildDeleteData({
    required String? noteId,
  }) {
    if (noteId == null) {
      return null;
    }

    return NoteDeleteData(
      noteId: noteId,
    );
  }
}
