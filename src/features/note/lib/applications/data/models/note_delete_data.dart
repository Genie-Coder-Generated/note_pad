import 'package:equatable/equatable.dart';

class NoteDeleteData extends Equatable {
  final String noteId;

  final String? imgUrl;

  const NoteDeleteData({required this.noteId, this.imgUrl});

  @override
  List<Object?> get props => [noteId, imgUrl];
}
