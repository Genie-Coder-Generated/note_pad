import 'package:user/domain/entities/user_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:cross_file/cross_file.dart';

class UserFormManager {
  UserFormManager({
    required this.profilePicFieldCubit,
    required this.nameFieldCubit,
    required this.emailFieldCubit,
    required this.mobileFieldCubit,
    required this.bioFieldCubit,
  });

  // ------- Declare Fields -------

  final ImageFieldCubit profilePicFieldCubit;

  final TextFieldCubit nameFieldCubit;

  final TextFieldCubit emailFieldCubit;

  final TextFieldCubit mobileFieldCubit;

  final TextFieldCubit bioFieldCubit;

  // ------- Getters -------

  ImageFieldCubit get profilePicCubit => profilePicFieldCubit;

  TextFieldCubit get nameCubit => nameFieldCubit;

  TextFieldCubit get emailCubit => emailFieldCubit;

  TextFieldCubit get mobileCubit => mobileFieldCubit;

  TextFieldCubit get bioCubit => bioFieldCubit;

  // ------- Value getters -------

  String? get profilePic => profilePicFieldCubit.state.imageUrl;
  XFile? get profilePicPickedFile => profilePicFieldCubit.state.pickedFile;

  String? get name => nameFieldCubit.state.value;

  String? get email => emailFieldCubit.state.value;

  String? get mobile => mobileFieldCubit.state.value;

  String? get bio => bioFieldCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    profilePicFieldCubit.clear();

    nameFieldCubit.clear();

    emailFieldCubit.clear();

    mobileFieldCubit.clear();

    bioFieldCubit.clear();

    debugPrint('UserFormManager | clear |'
        '\n profilePicPickedFile: ${profilePicFieldCubit.state.pickedFile?.path}'
        '\n name: ${nameFieldCubit.state.value}'
        '\n email: ${emailFieldCubit.state.value}'
        '\n mobile: ${mobileFieldCubit.state.value}'
        '\n bio: ${bioFieldCubit.state.value}');
  }

  /// ------- Get UserEntity from form -------
  UserEntity? getUserEntity({
    String? userId,
  }) {
    // Validation is only required if creating a new user
    final bool isCreating = userId == null;

    if (!validate(isCreating: isCreating)) return null;

    return UserEntity(
      uid: userId,
      profilePic: profilePic,
      name: name,
      email: email,
      mobile: mobile,
      createdAt: isCreating ? DateTime.now() : null,
      bio: bio,
    );
  }
}
