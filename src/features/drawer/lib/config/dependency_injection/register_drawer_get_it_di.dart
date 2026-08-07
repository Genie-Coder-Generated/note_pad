import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:drawer/view_models/current_user_hydrated_cubit.dart';

void registerDrawerGetItDI() {
  /// -----------------Drawer------------------

  sl.registerLazySingleton(() => CurrentUserHydratedCubit());
}
