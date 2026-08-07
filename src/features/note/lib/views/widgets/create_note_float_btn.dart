import 'package:flutter/material.dart';
import 'package:note/views/screens/note_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note/view_models/edit_note_cubit/edit_note_cubit.dart';

class CreateNoteFloatBtn extends StatelessWidget {
  const CreateNoteFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createNoteHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const NoteEditScreen(),
        onWillPop: () => context.read<EditNoteCubit>().clear(),
      ).show(),
    );
  }
}
