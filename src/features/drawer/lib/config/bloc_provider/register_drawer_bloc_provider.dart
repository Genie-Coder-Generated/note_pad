import 'package:drawer/view_models/current_user_hydrated_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:provider/single_child_widget.dart';

// ---- Drawer ------

late CurrentUserHydratedCubit _currentUserHydratedCubit;

void initDrawerBlocProvider() {
  // ---- Drawer Init ------

  _currentUserHydratedCubit = sl<CurrentUserHydratedCubit>();
}

void disposeDrawerBlocProvider() {
  // ---- Drawer Dispose ------

  _currentUserHydratedCubit.close();
}

List<SingleChildWidget> drawerBlocProviders = [
  BlocProvider<CurrentUserHydratedCubit>.value(
    value: _currentUserHydratedCubit,
  ),
];
