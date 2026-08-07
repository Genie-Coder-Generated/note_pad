import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:note/applications/data/models/note_form_data.dart';
import 'package:note/applications/data/models/note_delete_data.dart';
import 'package:note/applications/data/models/note_list_query.dart';
import 'package:note/applications/data/models/note_query.dart';
import 'package:note/data/data_sources/fire_store_data_sources/i_data_sources/i_note_service_fire_store_data_source.dart';

import '../../data/models/note_model.dart';
import '../entities/note_entity.dart';
import 'i_repositories/i_note_repository.dart';

import 'package:auth/auth.dart';

class NoteRepositoryFireStoreDataSourceImpl implements INoteRepository {
  NoteRepositoryFireStoreDataSourceImpl(
      {required this.iAuthStateServiceFirebaseAuthDataSource,
      required this.iNoteServiceFireStoreDataSource});

  final INoteServiceFireStoreDataSource iNoteServiceFireStoreDataSource;
  final IAuthStateServiceFirebaseAuthDataSource
      iAuthStateServiceFirebaseAuthDataSource;

  @override
  Future<Either<IFailure, String>> saveNote(NoteFormData noteFormData) async {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return const Left<AuthFailure, String>(
            AuthFailure(AuthFailureType.userNotFound));
      }

      NoteEntity noteEntity = noteFormData.noteEntity;
      final NoteModel noteModel = NoteModel.fromJson(noteEntity.toJson());

      final String? noteId = await iNoteServiceFireStoreDataSource.saveNote(
        note: noteModel,
        userId: userId,
      );

      if (noteId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(noteId);
    } catch (e) {
      debugPrint(
          'NoteRepositoryFireStoreDataSourceImpl | saveNote | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateNote(NoteFormData noteFormData) async {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return const Left<AuthFailure, bool>(
            AuthFailure(AuthFailureType.userNotFound));
      }

      NoteEntity noteEntity = noteFormData.noteEntity;
      final NoteModel noteModel = NoteModel.fromJson(noteEntity.toJson());

      bool isUpdated = await iNoteServiceFireStoreDataSource.updateNote(
        note: noteModel,
        userId: userId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'NoteRepositoryFireStoreDataSourceImpl | updateNote | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteNote(
      NoteDeleteData noteDeleteData) async {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return const Left<AuthFailure, bool>(
            AuthFailure(AuthFailureType.userNotFound));
      }

      String noteId = noteDeleteData.noteId;

      bool hasDeleted = await iNoteServiceFireStoreDataSource.deleteNote(
        noteId: noteId,
        userId: userId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'NoteRepositoryFireStoreDataSourceImpl | deleteNote | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, NoteEntity>> getNote(NoteQuery noteQuery) async {
    try {
      final String? noteId = noteQuery.noteId;

      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (noteId == null || userId == null) {
        return const Left<FireStoreDbFailure, NoteEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final NoteEntity? note = await iNoteServiceFireStoreDataSource.getNote(
        noteId: noteId,
        userId: userId,
      );

      if (note == null) {
        return const Left<DbFailure, NoteEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, NoteEntity>(note);
    } catch (e) {
      debugPrint('NoteRepositoryFireStoreDataSourceImpl | getNote | error: $e');
      return const Left<DbFailure, NoteEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<NoteEntity>>> getStreamAllNotes(
      NoteListQuery noteListQuery) {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return none();
      }

      return optionOf<Stream<List<NoteEntity>>>(
          iNoteServiceFireStoreDataSource.getStreamAllNotes(
        userId: userId,
      ));
    } catch (e) {
      debugPrint(
          'NoteRepositoryFireStoreDataSourceImpl | getStreamAllNotes | error: $e');
      return none();
    }
  }
}
