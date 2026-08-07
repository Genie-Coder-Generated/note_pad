import 'package:loading_state/loading_state.dart';
import 'package:navigation_without_context/di/register_navigator_get_it_di.dart';
import 'package:register/dependency_injection/register_validators_get_it_di.dart';

import 'package:image_picker_adapter/image_picker_adapter.dart';

void registerCommonServiceGetItDI() {
  /// Services
  registerNavigatorGetItDi();
  registerValidatorsGetItDi();

  /// Use cases

  /// View Models
  sl.registerFactory(() => LoadingCubit());

  registerImagePickerAdapterDependencies();
}
