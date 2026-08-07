import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_builder/build_loading.dart';
import 'package:note/domain/entities/note_entity.dart';
import 'package:note/view_models/note_list_cubit/note_list_cubit.dart';
import 'package:note/view_models/note_search_cubit/note_search_cubit.dart';
import 'package:note/views/widgets/note_list_builder.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

class NoteListLoader extends StatelessWidget {
  const NoteListLoader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<NoteSearchCubit, NoteSearchState>(
      builder: (context, searchState) {
        // Check if there is an active search query
        if (searchState is NoteSearchListLoaded &&
            searchState.noteSearchList.isNotEmpty) {
          return NoteListBuilder(notes: searchState.noteSearchList);
        }
        return BlocBuilder<NoteListCubit, NoteListState>(
            bloc: context.read<NoteListCubit>()..loadAllNotes(),
            buildWhen: (previous, current) =>
                previous != current && current is NoteListLoaded,
            builder: (context, state) {
              if (state is NoteListLoaded) {
                final List<NoteEntity> notes = state.noteList;
                debugPrint('NoteList | notes length: ${notes.length}');

                return NoteListBuilder(notes: notes);
              } else if (state is NoteListLoading) {
                return const BuildLoading();
              } else if (state is NoteListLoadingFailed) {
                return ErrorMsgBuilder(title: state.message);
              } else {
                return const StateMessageBuilder(title: 'No Note Available.');
              }
            });
      },
    );
  }
}
