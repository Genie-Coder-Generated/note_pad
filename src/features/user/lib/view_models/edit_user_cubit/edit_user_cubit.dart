import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user/applications/data/builders/i_builder/i_user_data_builder.dart';
import 'package:user/applications/data/models/user_form_data.dart';
import 'package:user/applications/managers/user_data_manager.dart';
import 'package:user/applications/managers/user_form_manager.dart';

import 'package:user/applications/managers/user_image_state_manager.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:user/user.dart';

part 'edit_user_state.dart';

class EditUserCubit extends Cubit<EditUserState> {
  EditUserCubit({
    required this.userFormManager,
    required this.userDataManager,
    required this.userDataBuilder,
    required this.userImageStateManager,
  }) : super(const EditUserState());

  // ------- Field declarations -------
  final UserFormManager userFormManager;
  final UserDataManager userDataManager;
  final IUserDataBuilder userDataBuilder;

  final UserImageStateManager userImageStateManager;

  ImageFieldCubit get profilePicFieldCubit => userFormManager.profilePicCubit;

  TextFieldCubit get nameFieldCubit => userFormManager.nameCubit;

  TextFieldCubit get emailFieldCubit => userFormManager.emailCubit;

  TextFieldCubit get mobileFieldCubit => userFormManager.mobileCubit;

  TextFieldCubit get bioFieldCubit => userFormManager.bioCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    userFormManager.clear();
    emit(const EditUserState());
  }

  void initialize(UserEntity? user) {
    final bool isUpdate = user?.uid != null;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        userId: user?.uid,
      ),
    );

    if (!isUpdate || user == null) return;

    nameFieldCubit.onChanged(user.name);

    emailFieldCubit.onChanged(user.email);

    mobileFieldCubit.onChanged(user.mobile);

    bioFieldCubit.onChanged(user.bio);
  }

  // -------- Submit User Edit Form -------------
  void submitUserForm({String? userId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        userFormManager.validate(isCreating: userId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('User Form validation failed')));
      return;
    }

    submit(userId: userId);
  }

  // ----- Save / Update the User Entity -------
  Future<void> submit({String? userId}) async {
    final UserFormData? userFormData = _buildUserFormData(userId: userId);

    if (userFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid User Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (userId == null) {
        userId = await userDataManager.saveUserInfo(userFormData: userFormData);
      } else {
        await userDataManager.updateUserInfo(userFormData: userFormData);
      }

      await userImageStateManager.uploadImage(
        userId: userId,
        pickedFile: userFormManager.profilePicPickedFile,
        cubit: profilePicFieldCubit,
      );

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  UserFormData? _buildUserFormData({String? userId}) {
    final UserEntity? userEntity = userFormManager.getUserEntity(
      userId: userId ?? state.userId,
    );

    return userDataBuilder.buildFormData(
      userEntity: userEntity,
    );
  }
}
