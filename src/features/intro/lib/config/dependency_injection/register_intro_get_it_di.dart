import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:intro/intro.dart';


void registerIntroGetItDi() {
  sl.registerLazySingleton(() => IntroHydratedCubit());
  sl.registerLazySingleton(() => SliderCounterCubit());

}
