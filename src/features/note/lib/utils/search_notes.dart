import 'package:note/domain/entities/note_entity.dart';
import 'package:reusable_list_view/extensions/list_filter_extension.dart';

List<NoteEntity> searchNotes({
  required List<NoteEntity> allNotes,
  String? query,
}) {
  query = query?.trim().toLowerCase() ?? '';
  if (query.isEmpty) {
    return allNotes;
  }

  return allNotes.filter([
    (note) => note.id,
    (note) => note.title,
    (note) => note.category,
    (note) => note.content,
  ], query);
}
