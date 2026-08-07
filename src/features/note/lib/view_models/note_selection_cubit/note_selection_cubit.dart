import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:note/domain/entities/note_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:note/constants/note_router_path_const.dart';

// Note selection state class
part 'note_selection_state.dart';

// Start Note Selection Cubit from here
class NoteSelectionCubit extends Cubit<NoteSelectionState>
    implements Disposable {
  NoteSelectionCubit() : super(NoteSelectInitial());

  void selectNote({required NoteEntity noteEntity}) {
    debugPrint('SelectNoteCubit | selectNote | ${noteEntity.toString()}');
    emit(NoteSelected(noteEntity));

    navigator.pushNamed(NoteRouterPathConst.noteDetailsScreenRoute);
  }

  void unSelectNote() => emit(NoteUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
