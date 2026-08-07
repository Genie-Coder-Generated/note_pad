import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';

void registerValidatorsGetItDi() {
  // ✅ Global Validators

  sl.registerLazySingleton<EmailValidator>(() => EmailValidator());
  sl.registerLazySingleton<PhoneNumberValidator>(() => PhoneNumberValidator());
  sl.registerLazySingleton<RequiredFieldValidator>(
      () => RequiredFieldValidator());
  sl.registerLazySingleton<PositiveNumberValidator>(
      () => PositiveNumberValidator());
  sl.registerLazySingleton<IntegerValidator>(() => IntegerValidator());
}
