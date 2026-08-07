import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:note/views/widgets/create_note_float_btn.dart';

import 'package:note/views/widgets/note_details_app_bar.dart';

import 'package:note/views/widgets/build_note_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note/view_models/note_selection_cubit/note_selection_cubit.dart';

class NoteDetailsScreen extends StatelessWidget {
  const NoteDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<NoteSelectionCubit>().unSelectNote(),
      child: Scaffold(
        appBar: const NoteDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildNoteDetails(),
        ),
        floatingActionButton: const CreateNoteFloatBtn(),
      ),
    );
  }
}
