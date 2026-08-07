import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note/note.dart';
import 'package:note/applications/data/models/note_delete_data.dart';
import 'package:note/applications/managers/note_data_manager.dart';
import 'package:note/applications/data/builders/i_builder/i_note_data_builder.dart';
import 'package:note/applications/managers/note_form_manager.dart';
import 'package:note/domain/entities/note_entity.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

part 'note_delete_state.dart';

class NoteDeleteCubit extends Cubit<NoteDeleteState> {
  NoteDeleteCubit({
    required this.noteFormManager,
    required this.noteDataBuilder,
    required this.noteDataManager,
  }) : super(const NoteDeleteState());

  final NoteFormManager noteFormManager;
  final NoteDataManager noteDataManager;
  final INoteDataBuilder noteDataBuilder;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteNoteFromForm({
    required String noteId,
  }) async {
    await deleteNote(
      noteId: noteId,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteNoteByEntity({
    required NoteEntity noteEntity,
  }) async {
    await deleteNote(
      noteId: noteEntity.id,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteNote({
    required String? noteId,
  }) async {
    final NoteDeleteData? deleteData = _buildNoteDeleteData(
      noteId: noteId,
    );

    if (deleteData == null) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Missing required data identifiers.')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      await Future.wait([
        // 1. Erase Note document data
        noteDataManager.deleteNoteInfo(
          noteDeleteData: deleteData,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('NoteDeleteCubit | deleteNote | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  NoteDeleteData? _buildNoteDeleteData({
    required String? noteId,
  }) {
    return noteDataBuilder.buildDeleteData(
      noteId: noteId,
    );
  }
}
