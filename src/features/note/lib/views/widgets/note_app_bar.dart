import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_app_bar/reusable_app_bar.dart';
import 'package:note/view_models/note_search_cubit/note_search_cubit.dart';
import 'package:note/views/widgets/note_app_bar_action_list.dart';

// Title, Sub-Title, Profile App Bar
class NoteAppBar extends StatelessWidget implements PreferredSizeWidget {
  const NoteAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return SearchableAppBar(
      leadingWidth: 8.0,
      searchController: TextEditingController(text: ''),
      onChanged: (String txt) =>
          context.read<NoteSearchCubit>().filterNotes(txt),
      onTapClearIcon: () => context.read<NoteSearchCubit>().filterNotes(''),
      actionsList: noteAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
