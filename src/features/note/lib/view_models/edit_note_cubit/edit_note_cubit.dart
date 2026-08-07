import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note/applications/data/builders/i_builder/i_note_data_builder.dart';
import 'package:note/applications/data/models/note_form_data.dart';
import 'package:note/applications/managers/note_data_manager.dart';
import 'package:note/applications/managers/note_form_manager.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:note/note.dart';

part 'edit_note_state.dart';

class EditNoteCubit extends Cubit<EditNoteState> {
  EditNoteCubit({
    required this.noteFormManager,
    required this.noteDataManager,
    required this.noteDataBuilder,
  }) : super(const EditNoteState());

  // ------- Field declarations -------
  final NoteFormManager noteFormManager;
  final NoteDataManager noteDataManager;
  final INoteDataBuilder noteDataBuilder;

  TextFieldCubit get titleFieldCubit => noteFormManager.titleCubit;

  TextFieldCubit get categoryFieldCubit => noteFormManager.categoryCubit;

  SwitchCubit get isFavoriteSwitchCubit => noteFormManager.isFavoriteCubit;

  TextFieldCubit get contentFieldCubit => noteFormManager.contentCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    noteFormManager.clear();
    emit(const EditNoteState());
  }

  void initialize(NoteEntity? note) {
    final bool isUpdate = note?.id != null;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        noteId: note?.id,
      ),
    );

    if (!isUpdate || note == null) return;

    titleFieldCubit.onChanged(note.title);

    categoryFieldCubit.onChanged(note.category);

    isFavoriteSwitchCubit.toggle(value: note.isFavorite);

    contentFieldCubit.onChanged(note.content);
  }

  // -------- Submit Note Edit Form -------------
  void submitNoteForm({String? noteId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        noteFormManager.validate(isCreating: noteId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Note Form validation failed')));
      return;
    }

    submit(noteId: noteId);
  }

  // ----- Save / Update the Note Entity -------
  Future<void> submit({String? noteId}) async {
    final NoteFormData? noteFormData = _buildNoteFormData(noteId: noteId);

    if (noteFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid Note Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (noteId == null) {
        noteId = await noteDataManager.saveNoteInfo(noteFormData: noteFormData);
      } else {
        await noteDataManager.updateNoteInfo(noteFormData: noteFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  NoteFormData? _buildNoteFormData({String? noteId}) {
    final NoteEntity? noteEntity = noteFormManager.getNoteEntity(
      noteId: noteId ?? state.noteId,
    );

    return noteDataBuilder.buildFormData(
      noteEntity: noteEntity,
    );
  }
}
