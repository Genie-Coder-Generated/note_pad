import 'package:note/view_models/save_note_list_cubit/save_note_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeNoteGetItDI() {
  /// ----------------- Note Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveNoteListCubit(
        noteDataManager: sl(),
      ));
}
