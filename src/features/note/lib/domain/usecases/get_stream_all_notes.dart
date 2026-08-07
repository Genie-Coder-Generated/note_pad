import 'package:dartz/dartz.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:note/domain/entities/note_entity.dart';
import 'package:note/domain/repositories/i_repositories/i_note_repository.dart';
import 'package:note/applications/data/models/note_list_query.dart';

class GetStreamAllNotes
    implements IOptionStreamUseCase<List<NoteEntity>, NoteListQuery> {
  final INoteRepository _iNoteRepository;

  GetStreamAllNotes(this._iNoteRepository);

  @override
  Option<Stream<List<NoteEntity>>> call(NoteListQuery params) =>
      _iNoteRepository.getStreamAllNotes(params);
}
