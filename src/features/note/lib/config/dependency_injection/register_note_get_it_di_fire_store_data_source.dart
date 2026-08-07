import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:note/note.dart';
// import 'package:register/register.dart';

void registerNoteGetItDIFireStoreDataSource() {
  /// ----------------- Note Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<INoteServiceFireStoreDataSource>(
      () => NoteServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<INoteRepository>(() =>
      NoteRepositoryFireStoreDataSourceImpl(
          iAuthStateServiceFirebaseAuthDataSource: sl(),
          iNoteServiceFireStoreDataSource: sl()));
}
