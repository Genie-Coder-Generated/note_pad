import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note/note.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';
import 'package:note/view_models/save_note_list_cubit/save_note_list_cubit.dart';
import 'package:note/view_models/note_delete_cubit/note_delete_cubit.dart';



import 'package:note/view_models/note_search_cubit/note_search_cubit.dart';


abstract final class NoteBlocProvider {
  static List<SingleChildWidget> get providers => [
    // ---- Note Bloc Provider ------
    BlocProvider<NoteSelectionCubit>.value(
      value: sl<NoteSelectionCubit>(),
    ),
    BlocProvider<EditNoteCubit>(
      create: (BuildContext context) => sl<EditNoteCubit>(),
    ),
    BlocProvider<NoteListCubit>(
      create: (BuildContext context) => sl<NoteListCubit>(),
    ),
    BlocProvider<SaveNoteListCubit>(
      create: (BuildContext context) => sl<SaveNoteListCubit>(),
    ),
    
    BlocProvider<NoteDeleteCubit>(
      create: (BuildContext context) => sl<NoteDeleteCubit>(),
    ),
    
    
    BlocProvider<NoteSearchCubit>(
      create: (BuildContext context) => sl<NoteSearchCubit>(),
    ),
    
  ];
}