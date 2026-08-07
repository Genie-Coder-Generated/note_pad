import 'package:equatable/equatable.dart';

class NoteQuery extends Equatable {
  final String? noteId;

  const NoteQuery({
    this.noteId,
  });

  @override
  List<Object?> get props => [
        noteId,
      ];
}
