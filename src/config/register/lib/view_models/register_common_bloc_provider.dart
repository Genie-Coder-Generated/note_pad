import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_state/loading_state.dart';
import 'package:provider/single_child_widget.dart';
// import 'package:register/register.dart';

import 'package:image_picker_adapter/image_picker_adapter.dart';

// ---- Common bloc provider ------

late LoadingCubit _loadingCubit;

void initCommonBlocProvider() {
  // ---- Common Cubit Init ------
  _loadingCubit = sl<LoadingCubit>();

  initImagePickerAdapterBlocProvider();
}

void disposeCommonBlocProvider() {
  // ---- Common Cubit Dispose ------
  _loadingCubit.close();

  disposeImagePickerAdapterBlocProvider();
}

List<SingleChildWidget> commonBlocProviders = [
  // ---- Common Cubit Bloc Provider ------
  BlocProvider<LoadingCubit>(create: (BuildContext context) => _loadingCubit),

  ...imagePickerAdapterBlocProviders,
];
