import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user/domain/entities/user_entity.dart';
import 'package:user/view_models/user_selection_cubit/user_selection_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';



import 'user_image_picker.dart';

class BuildUserDetails extends StatelessWidget {
  const BuildUserDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<UserSelectionCubit, UserSelectionState>(
      builder: (context, state) {
        if (state is UserSelected) {
          final UserEntity user = state.userEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- User ProfilePic -------
              if (user.profilePic == null)
                UserImagePicker(imgUrl: user.profilePic),
              if (user.profilePic != null)
                AppCircleAvatar(imageSource: user.profilePic, radius: 100),

              // ----- User Name Info -------
              Text(user.name ?? 'No name Available',
                  style: AppTextStyles.titleLarge),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No user selected.');
        }
      },
    );
  }
}
