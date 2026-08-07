import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:note/domain/entities/note_entity.dart';
import 'package:note/view_models/note_list_cubit/note_list_cubit.dart';
import 'package:note/views/widgets/note_details_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class NoteDetailsListLoader extends StatelessWidget {
  const NoteDetailsListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NoteListCubit, NoteListState>(
        bloc: context.read<NoteListCubit>()..loadAllNotes(),
        buildWhen: (previous, current) => previous != current,
        builder: (context, state) {
          if (state is NoteListLoaded) {
            final List<NoteEntity> notes = state.noteList;
            debugPrint('NoteList | notes length: ${notes.length}');

            return NoteDetailsListBuilder(notes: notes);
          } else if (state is NoteListLoading) {
            return const BuildLoading();
          } else if (state is NoteListLoadingFailed) {
            return ErrorMsgBuilder(title: state.message);
          } else {
            return const StateMessageBuilder(title: 'No Note Available.');
          }
        });
  }
}
