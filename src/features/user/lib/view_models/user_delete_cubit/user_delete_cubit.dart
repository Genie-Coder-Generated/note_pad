import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user/user.dart';
import 'package:user/applications/data/models/user_delete_data.dart';
import 'package:user/applications/managers/user_data_manager.dart';
import 'package:user/applications/data/builders/i_builder/i_user_data_builder.dart';
import 'package:user/applications/managers/user_form_manager.dart';
import 'package:user/domain/entities/user_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:flutter/foundation.dart';

import 'package:user/applications/managers/user_image_state_manager.dart';

part 'user_delete_state.dart';

class UserDeleteCubit extends Cubit<UserDeleteState> {
  UserDeleteCubit({
    required this.userFormManager,
    required this.userDataBuilder,
    required this.userDataManager,
    required this.userImageStateManager,
  }) : super(const UserDeleteState());

  final UserFormManager userFormManager;
  final UserDataManager userDataManager;
  final IUserDataBuilder userDataBuilder;

  final UserImageStateManager userImageStateManager;

  ImageFieldCubit get profilePicFieldCubit => userFormManager.profilePicCubit;

  /// Entrypoint 1: Form-Based Deletion (Uses active form manager cubit instances)
  Future<void> deleteUserFromForm({
    required String userId,
  }) async {
    await deleteUser(
      userId: userId,
      profilePic: profilePicFieldCubit.state.imageUrl,
      profilePicCubit: profilePicFieldCubit,
    );
  }

  /// Entrypoint 2: Direct List-Item Deletion (Passes entity down directly from UI row item context)
  Future<void> deleteUserByEntity({
    required UserEntity userEntity,
  }) async {
    await deleteUser(
      userId: userEntity.uid,
      profilePic: userEntity.profilePic,
    );
  }

  /// 🔐 Core Private Worker Method (Handles actual deletion sequencing)
  Future<void> deleteUser({
    required String? userId,
    String? profilePic,
    ImageFieldCubit? profilePicCubit,
  }) async {
    final UserDeleteData? deleteData = _buildUserDeleteData(
      userId: userId,
    );

    if (deleteData == null) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('Missing required data identifiers.')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      await Future.wait([
        // 1. Erase User document data
        userDataManager.deleteUserInfo(
          userDeleteData: deleteData,
        ),

        // 2. Clean up User Images

        userImageStateManager.deleteImage(
          imgUrl: profilePic,
          cubit: profilePicCubit,
        ),
      ]);

      emit(state.copyWith(formStatus: SubmissionSuccess()));
    } catch (e) {
      debugPrint('UserDeleteCubit | deleteUser | error: $e');
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Deletion failed.')));
    }
  }

  UserDeleteData? _buildUserDeleteData({
    required String? userId,
  }) {
    return userDataBuilder.buildDeleteData(
      userId: userId,
    );
  }
}
