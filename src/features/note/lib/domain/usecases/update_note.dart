import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:note/applications/data/models/note_form_data.dart';
import 'package:note/domain/repositories/i_repositories/i_note_repository.dart';

class UpdateNote implements IEitherUseCase<bool, NoteFormData> {
  final INoteRepository _iNoteRepository;

  UpdateNote(this._iNoteRepository);

  @override
  Future<Either<IFailure, bool>> call(NoteFormData params) async =>
      _iNoteRepository.updateNote(params);
}
