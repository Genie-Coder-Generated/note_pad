import 'package:flutter/material.dart';
import 'package:user/constants/user_txt_const.dart';
import 'user_text_field.dart';
import 'user_form_submit_button.dart';
import 'package:user/domain/entities/user_entity.dart';
import 'package:user/view_models/edit_user_cubit/edit_user_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:user/views/widgets/user_image_picker.dart';


class UserEditForm extends StatelessWidget {
  const UserEditForm({super.key, this.user});

  final UserEntity? user;

  @override
  Widget build(BuildContext context) {
    final editUserCubit = context.read<EditUserCubit>();
    final formKey = editUserCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditUserCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editUserCubit.state.isUpdate || user?.uid != null
                  ? UserTxtConst.updateUser
                  : UserTxtConst.newUser,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- User Profile Pic Picker -------
            UserImagePicker(
              imgUrl: user?.profilePic,
              onChanged: context
                  .read<EditUserCubit>()
                  .profilePicFieldCubit
                  .selectImage,
            ),

            // ----- User Name input Field -------
            UserTextField(
              labelText: UserTxtConst.userName,
              hintText: UserTxtConst.enterUserName,
              fieldCubit: editUserCubit.nameFieldCubit,
              keyboardType: TextInputType.name,
            ),

            // ----- User Email input Field -------
            UserTextField(
              labelText: UserTxtConst.userEmail,
              hintText: UserTxtConst.enterUserEmail,
              fieldCubit: editUserCubit.emailFieldCubit,
              keyboardType: TextInputType.emailAddress,
            ),

            // ----- User Mobile input Field -------
            UserTextField(
              labelText: UserTxtConst.userMobile,
              hintText: UserTxtConst.enterUserMobile,
              fieldCubit: editUserCubit.mobileFieldCubit,
              keyboardType: TextInputType.phone,
            ),

            // ----- User Bio input Field -------
            UserTextField(
              labelText: UserTxtConst.userBio,
              hintText: UserTxtConst.enterUserBio,
              fieldCubit: editUserCubit.bioFieldCubit,
            ),

            const SizedBox(height: 8),

            UserFormSubmitButton(userId: user?.uid),
          ],
        ),
      ),
    );
  }
}
