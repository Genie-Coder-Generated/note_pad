// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';

import 'register_fake_note_get_it_di.dart';
import 'register_note_form_fields_get_it_di.dart';

import 'register_note_get_it_di_fire_store_data_source.dart';

import 'package:note/note.dart';

import 'package:note/applications/data/builders/i_builder/i_note_data_builder.dart';
import 'package:note/applications/data/builders/note_data_builder.dart';

import 'package:note/applications/managers/note_data_manager.dart';
import 'package:note/applications/managers/note_form_manager.dart';



import 'package:note/view_models/note_delete_cubit/note_delete_cubit.dart';

import 'package:note/view_models/note_search_cubit/note_search_cubit.dart';

// Form Fields & Manager imports

void registerNoteGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- Note Dependency Injection ----------------

  // 🗄 Data Sources

  registerNoteGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveNote>(() => SaveNote(sl()));
  sl.registerLazySingleton<UpdateNote>(() => UpdateNote(sl()));
  sl.registerLazySingleton<DeleteNote>(() => DeleteNote(sl()));

  sl.registerLazySingleton<GetStreamAllNotes>(() => GetStreamAllNotes(sl()));

  // 🎯 Form Fields & Manager register
  registerNoteFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<NoteDataManager>(
    () => NoteDataManager(
      saveNote: sl<SaveNote>(),
      updateNote: sl<UpdateNote>(),
      deleteNote: sl<DeleteNote>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<INoteDataBuilder>(() => NoteDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeNoteGetItDI();

  // 📡 View Models

  sl.registerLazySingleton<NoteListCubit>(
      () => NoteListCubit(getStreamAllNotes: sl<GetStreamAllNotes>()));
  sl.registerFactory<NoteSearchCubit>(
      () => NoteSearchCubit(noteListCubit: sl<NoteListCubit>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<NoteSelectionCubit>(() => NoteSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<NoteDeleteCubit>(
    () => NoteDeleteCubit(
      noteFormManager: sl<NoteFormManager>(),
      noteDataBuilder: sl<INoteDataBuilder>(),
      noteDataManager: sl<NoteDataManager>(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditNoteCubit>(
    () => EditNoteCubit(
      noteDataBuilder: sl<INoteDataBuilder>(),
      noteFormManager: sl<NoteFormManager>(),
      noteDataManager: sl<NoteDataManager>(),
    ),
  );
}
