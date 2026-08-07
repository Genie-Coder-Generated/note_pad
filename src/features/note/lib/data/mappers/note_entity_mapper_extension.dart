import 'package:note/data/models/note_model.dart';
import 'package:note/domain/entities/note_entity.dart';

extension NoteModelToEntity on NoteModel {
  NoteEntity toEntity() {
    return NoteEntity(
        id: id,
        title: title,
        category: category,
        isFavorite: isFavorite,
        createdAt: createdAt,
        updatedAt: updatedAt,
        content: content);
  }
}

extension NoteEntityToModel on NoteEntity {
  NoteModel toModel() {
    return NoteModel(
        id: id,
        title: title,
        category: category,
        isFavorite: isFavorite,
        createdAt: createdAt,
        updatedAt: updatedAt,
        content: content);
  }
}
