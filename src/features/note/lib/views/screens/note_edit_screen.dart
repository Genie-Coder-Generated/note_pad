import 'package:builder_state/widget_initializer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note/view_models/edit_note_cubit/edit_note_cubit.dart';
import 'package:note/view_models/note_selection_cubit/note_selection_cubit.dart';
import 'package:note/domain/entities/note_entity.dart';
import 'package:note/views/widgets/note_edit_form.dart';

class NoteEditScreen extends StatelessWidget {
  const NoteEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NoteSelectionCubit, NoteSelectionState>(
      builder: (context, state) {
        final NoteEntity? note = _getSelectedNote(state);

        return WidgetInitializer<NoteEntity?>(
          args: note,
          onInit: (entity) => context.read<EditNoteCubit>().initialize(entity),
          // Note Edit Form to Add or Update Note Info
          child: NoteEditForm(note: note),
        );
      },
    );
  }

  NoteEntity? _getSelectedNote(NoteSelectionState state) {
    return state is NoteSelected ? state.noteEntity : null;
  }
}
