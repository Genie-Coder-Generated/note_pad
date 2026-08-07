import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note/assets/mock_data/fake_note_data.dart';
import 'package:note/view_models/save_note_list_cubit/save_note_list_cubit.dart';
import 'package:reusable_button/reusable_button.dart';

class NoteListSaveRequestForm extends StatelessWidget {
  const NoteListSaveRequestForm({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: AppButton(
        title: 'Save',
        onPressed: () =>
            context.read<SaveNoteListCubit>().saveNotes(notes: fakeNotes),
      ),
    );
  }
}
