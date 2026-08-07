import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:user/domain/entities/user_entity.dart';
import 'package:get_it/get_it.dart';

import 'package:navigation_without_context/navigation_without_context.dart';

import 'package:user/constants/user_router_path_const.dart';

// User selection state class
part 'user_selection_state.dart';

// Start User Selection Cubit from here
class UserSelectionCubit extends Cubit<UserSelectionState>
    implements Disposable {
  UserSelectionCubit() : super(UserSelectInitial());

  void selectUser({required UserEntity userEntity}) {
    debugPrint('SelectUserCubit | selectUser | ${userEntity.toString()}');
    emit(UserSelected(userEntity));

    navigator.pushNamed(UserRouterPathConst.userDetailsScreenRoute);
  }

  void unSelectUser() => emit(UserUnSelect());

  // GetIt will automatically call this method when you clear/reset it
  @override
  Future<void> onDispose() async {
    close(); // Cleanly shuts down the BLoC stream
  }
}
