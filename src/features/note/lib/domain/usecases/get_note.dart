import 'package:i_tdd/i_tdd.dart';
import 'package:exception_type/exception_type.dart';
import 'package:dartz/dartz.dart';
import 'package:note/domain/entities/note_entity.dart';
import 'package:note/domain/repositories/i_repositories/i_note_repository.dart';
import 'package:note/applications/data/models/note_query.dart';

class GetNote implements IEitherUseCase<NoteEntity, NoteQuery> {
  final INoteRepository _iNoteRepository;

  GetNote(this._iNoteRepository);

  @override
  Future<Either<IFailure, NoteEntity>> call(NoteQuery params) async =>
      _iNoteRepository.getNote(params);
}
