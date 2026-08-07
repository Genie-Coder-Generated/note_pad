import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:user/constants/user_di_keys.dart';
import 'package:user/applications/managers/user_form_manager.dart';

void registerUserFormFieldsGetItDI() {
  // 🎯 User Form Field Cubits

  sl.registerFactory<ImageFieldCubit>(
    () => ImageFieldCubit(),
    instanceName: UserDIKeys.profilePicFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: UserDIKeys.nameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: UserDIKeys.emailFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: UserDIKeys.mobileFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: UserDIKeys.bioFieldCubit,
  );

  // 🛠 Managers
  // 📋 User Form Manager
  sl.registerLazySingleton<UserFormManager>(
    () => UserFormManager(
      profilePicFieldCubit:
          sl<ImageFieldCubit>(instanceName: UserDIKeys.profilePicFieldCubit),
      nameFieldCubit:
          sl<TextFieldCubit>(instanceName: UserDIKeys.nameFieldCubit),
      emailFieldCubit:
          sl<TextFieldCubit>(instanceName: UserDIKeys.emailFieldCubit),
      mobileFieldCubit:
          sl<TextFieldCubit>(instanceName: UserDIKeys.mobileFieldCubit),
      bioFieldCubit: sl<TextFieldCubit>(instanceName: UserDIKeys.bioFieldCubit),
    ),
  );
}
