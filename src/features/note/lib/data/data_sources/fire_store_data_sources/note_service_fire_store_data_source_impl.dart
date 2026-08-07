import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:note/constants/note_fire_store_path_const.dart';
import 'i_data_sources/i_note_service_fire_store_data_source.dart';

import '../../../domain/entities/note_entity.dart';
import '../../models/note_model.dart';

class NoteServiceFireStoreDataSourceImpl
    implements INoteServiceFireStoreDataSource {
  NoteServiceFireStoreDataSourceImpl({required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveNote({
    required NoteModel note,
    required String userId,
  }) async {
    try {
      final String collectionPath = NoteFireStorePathConst.noteCollection(
        userId: userId,
      );

      final String? noteId = await iFireStoreDbCrudService.saveDocument(
        data: note.toJson(),
        collectionPath: collectionPath,
        successTxt: 'Note Saved Successfully',
      );
      debugPrint(
          'NoteServiceFireStoreDataSourceImpl | saveNote | noteId: $noteId');

      if (noteId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: NoteModel(id: noteId).toJson(),
          collectionPath: collectionPath,
          id: noteId,
        );
        return noteId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'NoteServiceFireStoreDataSourceImpl | saveNote | Error saving Note: $e');
      return null;
    }
  }

  @override
  Future<bool> updateNote({
    required NoteModel note,
    required String userId,
  }) async {
    try {
      final String? noteId = note.id;

      if (noteId != null) {
        final String collectionPath = NoteFireStorePathConst.noteCollection(
          userId: userId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: note.toJson(),
          collectionPath: collectionPath,
          id: noteId,
          successTxt: 'Note updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'NoteServiceFireStoreDataSourceImpl | updateNote | Error updating Note: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteNote({
    required String noteId,
    required String userId,
  }) async {
    try {
      final String collectionPath = NoteFireStorePathConst.noteCollection(
        userId: userId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: noteId,
        successTxt: 'Note deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'NoteServiceFireStoreDataSourceImpl | deleteNote | Error deleting Note: $e');
      return false;
    }
  }

  @override
  Future<NoteEntity?> getNote({
    required String noteId,
    required String userId,
  }) async {
    try {
      final String collectionPath = NoteFireStorePathConst.noteById(
        noteId: noteId,
        userId: userId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: noteId);

      return json != null ? NoteModel.fromJson(json) : null;
    } catch (e) {
      debugPrint('NoteServiceFireStoreDataSourceImpl | getNote | error: $e');
      return null;
    }
  }

  @override
  Stream<List<NoteEntity>>? getStreamAllNotes({
    required String userId,
  }) {
    try {
      final String collectionPath = NoteFireStorePathConst.noteCollection(
        userId: userId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream((json) => NoteModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'NoteServiceFireStoreDataSourceImpl | getStreamAllNotes | error: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'updatedAt',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
