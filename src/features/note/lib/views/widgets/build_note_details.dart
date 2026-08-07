import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note/domain/entities/note_entity.dart';
import 'package:note/view_models/note_selection_cubit/note_selection_cubit.dart';
import 'package:note/view_models/edit_note_cubit/edit_note_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:note/constants/note_txt_const.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';



class BuildNoteDetails extends StatelessWidget {
  const BuildNoteDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NoteSelectionCubit, NoteSelectionState>(
      builder: (context, state) {
        if (state is NoteSelected) {
          final NoteEntity note = state.noteEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- Note Title Info -------
              Text(note.title ?? 'No title Available',
                  style: AppTextStyles.titleLarge),

              // ----- Note Category Info -------
              Text(note.category ?? 'No category Available',
                  style: AppTextStyles.titleLarge),

              // ----- Note IsFavorite Switch Button -------
              AppSwitchCard(
                title: NoteTxtConst.setNoteIsFavorite,
                activeTxt: NoteTxtConst.noteIsFavorite,
                disableTxt: NoteTxtConst.noteNotIsFavorite,
                onChanged: (bool isFavorite) => context
                    .read<EditNoteCubit>()
                    .isFavoriteSwitchCubit
                    .onChanged(isFavorite),
                initSwitched: context
                    .read<EditNoteCubit>()
                    .isFavoriteSwitchCubit
                    .state
                    .value,
              ),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No note selected.');
        }
      },
    );
  }
}
