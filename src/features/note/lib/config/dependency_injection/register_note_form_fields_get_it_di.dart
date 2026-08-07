import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:note/constants/note_di_keys.dart';
import 'package:note/applications/managers/note_form_manager.dart';

void registerNoteFormFieldsGetItDI() {
  // 🎯 Note Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: NoteDIKeys.titleFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: NoteDIKeys.categoryFieldCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: NoteDIKeys.isFavoriteSwitchCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: NoteDIKeys.contentFieldCubit,
  );

  // 🛠 Managers
  // 📋 Note Form Manager
  sl.registerLazySingleton<NoteFormManager>(
    () => NoteFormManager(
      titleFieldCubit:
          sl<TextFieldCubit>(instanceName: NoteDIKeys.titleFieldCubit),
      categoryFieldCubit:
          sl<TextFieldCubit>(instanceName: NoteDIKeys.categoryFieldCubit),
      isFavoriteSwitchCubit:
          sl<SwitchCubit>(instanceName: NoteDIKeys.isFavoriteSwitchCubit),
      contentFieldCubit:
          sl<TextFieldCubit>(instanceName: NoteDIKeys.contentFieldCubit),
    ),
  );
}
