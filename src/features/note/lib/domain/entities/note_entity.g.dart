// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'note_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

NoteEntity _$NoteEntityFromJson(Map<String, dynamic> json) => NoteEntity(
  id: json['id'] as String?,
  title: json['title'] as String?,
  category: json['category'] as String?,
  isFavorite: json['isFavorite'] as bool? ?? true,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  updatedAt: json['updatedAt'] == null
      ? DateTime.timestamp()
      : DateTime.parse(json['updatedAt'] as String),
  content: json['content'] as String?,
);

Map<String, dynamic> _$NoteEntityToJson(NoteEntity instance) =>
    <String, dynamic>{
      'id': ?instance.id,
      'title': ?instance.title,
      'category': ?instance.category,
      'isFavorite': ?instance.isFavorite,
      'createdAt': ?instance.createdAt?.toIso8601String(),
      'updatedAt': ?instance.updatedAt?.toIso8601String(),
      'content': ?instance.content,
    };
