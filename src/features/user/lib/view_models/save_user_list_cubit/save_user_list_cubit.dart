import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import 'package:user/user.dart';
import 'package:user/applications/managers/user_data_manager.dart';
import 'package:user/domain/entities/user_entity.dart';
import 'package:user/applications/data/models/user_form_data.dart';

// User save list item state
part 'save_user_list_state.dart';

// Start User Save List Item Cubit from here
class SaveUserListCubit extends Cubit<SaveUserListState> {
  SaveUserListCubit({
    required this.userDataManager,
  }) : super(SaveUserListInitial());

  final UserDataManager userDataManager;

  Future<void> saveUsers({required List<UserEntity> users}) async {
    emit(UserListSaving());

    for (var userEntity in users) {
      emit(UserSaving());

      final UserFormData userFormData = UserFormData(
        userEntity: userEntity,
      );

      userDataManager.saveUserInfo(userFormData: userFormData);
    }

    emit(UserListSaved());
  }
}
