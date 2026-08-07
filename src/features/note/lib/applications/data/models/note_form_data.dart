import 'package:equatable/equatable.dart';
import 'package:note/domain/entities/note_entity.dart';

class NoteFormData extends Equatable {
  final NoteEntity noteEntity;

  const NoteFormData({
    required this.noteEntity,
  });

  @override
  List<Object?> get props => [
        noteEntity,
      ];
}
