import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:note/applications/data/models/note_delete_data.dart';
import 'package:note/domain/repositories/i_repositories/i_note_repository.dart';

class DeleteNote implements IEitherUseCase<bool, NoteDeleteData> {
  final INoteRepository _iNoteRepository;

  DeleteNote(this._iNoteRepository);

  @override
  Future<Either<IFailure, bool>> call(NoteDeleteData params) async =>
      _iNoteRepository.deleteNote(params);
}
