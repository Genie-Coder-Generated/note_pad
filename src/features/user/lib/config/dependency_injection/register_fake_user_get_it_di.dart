import 'package:user/view_models/save_user_list_cubit/save_user_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeUserGetItDI() {
  /// ----------------- User Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveUserListCubit(
        userDataManager: sl(),
      ));
}
