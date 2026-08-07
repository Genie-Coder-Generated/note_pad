import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:note/note.dart';

// Auto generate Note entity from json and to json
part 'note_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class NoteEntity extends Equatable {
  // todo! create your required fields

  final String? id;

  final String? title;

  final String? category;

  @JsonKey(defaultValue: true)
  final bool? isFavorite;

  final DateTime? createdAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? updatedAt;

  final String? content;

  const NoteEntity({
    this.id,
    this.title,
    this.category,
    this.isFavorite,
    this.createdAt,
    this.updatedAt,
    this.content,
  });

  NoteEntity copyWith({
    String? id,
    String? title,
    String? category,
    bool? isFavorite,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? content,
  }) {
    return NoteEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      category: category ?? this.category,
      isFavorite: isFavorite ?? this.isFavorite,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      content: content ?? this.content,
    );
  }

  factory NoteEntity.fromJson(Map<String, dynamic> json) =>
      _$NoteEntityFromJson(json);

  Map<String, dynamic> toJson() => _$NoteEntityToJson(this);

  @override
  List<Object?> get props => [
        id,
        title,
        category,
        isFavorite,
        createdAt,
        updatedAt,
        content,
      ];
}
