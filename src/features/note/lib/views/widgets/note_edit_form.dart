import 'package:flutter/material.dart';
import 'package:note/constants/note_txt_const.dart';
import 'note_text_field.dart';
import 'note_form_submit_button.dart';
import 'package:note/domain/entities/note_entity.dart';
import 'package:note/view_models/edit_note_cubit/edit_note_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';



class NoteEditForm extends StatelessWidget {
  const NoteEditForm({super.key, this.note});

  final NoteEntity? note;

  @override
  Widget build(BuildContext context) {
    final editNoteCubit = context.read<EditNoteCubit>();
    final formKey = editNoteCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditNoteCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editNoteCubit.state.isUpdate || note?.id != null
                  ? NoteTxtConst.updateNote
                  : NoteTxtConst.newNote,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- Note Title input Field -------
            NoteTextField(
              labelText: NoteTxtConst.noteTitle,
              hintText: NoteTxtConst.enterNoteTitle,
              fieldCubit: editNoteCubit.titleFieldCubit,
              keyboardType: TextInputType.name,
            ),

            // ----- Note Category input Field -------
            NoteTextField(
              labelText: NoteTxtConst.noteCategory,
              hintText: NoteTxtConst.enterNoteCategory,
              fieldCubit: editNoteCubit.categoryFieldCubit,
            ),

            // ----- Note Is Favorite Switch Button -------
            AppSwitchCard(
              title: NoteTxtConst.setNoteIsFavorite,
              activeTxt: NoteTxtConst.noteIsFavorite,
              disableTxt: NoteTxtConst.noteNotIsFavorite,
              onChanged: (bool value) => context
                  .read<EditNoteCubit>()
                  .isFavoriteSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditNoteCubit>()
                  .isFavoriteSwitchCubit
                  .state
                  .value,
            ),

            // ----- Note Content input Field -------
            NoteTextField(
              labelText: NoteTxtConst.noteContent,
              hintText: NoteTxtConst.enterNoteContent,
              fieldCubit: editNoteCubit.contentFieldCubit,
            ),

            const SizedBox(height: 8),

            NoteFormSubmitButton(noteId: note?.id),
          ],
        ),
      ),
    );
  }
}
