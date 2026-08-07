import 'package:json_annotation/json_annotation.dart';
import 'package:note/domain/entities/note_entity.dart';
// import 'package:note/note.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Note entity from json and to json
part 'note_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class NoteModel extends NoteEntity {
  const NoteModel({
    super.id,
    super.title,
    super.category,
    super.isFavorite,
    super.createdAt,
    super.updatedAt,
    super.content,
  });

  factory NoteModel.fromJson(Map<String, dynamic> json) =>
      _$NoteModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$NoteModelToJson(this);
}
