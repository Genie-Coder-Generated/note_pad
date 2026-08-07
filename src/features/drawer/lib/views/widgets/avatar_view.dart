import 'package:app_style/app_style.dart';
import 'package:auth/auth.dart';
import 'package:drawer/view_models/current_user_hydrated_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker_adapter/image_picker_adapter.dart';
import 'package:user/view_models/edit_user_cubit/edit_user_cubit.dart';

class AvatarView extends StatelessWidget {
  const AvatarView({super.key});

  @override
  Widget build(BuildContext context) {
    return Form(
      child: BlocBuilder<CurrentUserHydratedCubit, CurrentUserEntity?>(
        builder: (context, user) {
          return Column(
            spacing: 12,
            children: [
              AppImagePicker(
                imageQuality: 35,
                maxHeight: 500,
                maxWidth: 500,
                imageSource: user?.avatarUrl,
                onChanged: (pickedFile) => context
                    .read<EditUserCubit>()
                    .profilePicFieldCubit
                    .selectImage(pickedFile),
              ),
              Padding(
                padding: const EdgeInsets.all(4.0),
                child: Text(
                  user?.name ?? '',
                  style: AppTextStyles.titleLarge,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
