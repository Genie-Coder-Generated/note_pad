import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note/view_models/note_search_cubit/note_search_cubit.dart';
import 'package:text_field_builder/text_field_builder.dart';

class NoteSearchField extends StatelessWidget {
  const NoteSearchField({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController searchController =
        TextEditingController(text: '');
    return AppSearchField(
      fieldModel: FieldModel(
        controller: searchController,
        onChanged: (String txt) =>
            context.read<NoteSearchCubit>().filterNotes(txt),
        onTapSuffixIcon: () => context.read<NoteSearchCubit>().filterNotes(''),
        radius: 10,
        filled: true,
        fillColor: Colors.white,
      ),
    );
  }
}
