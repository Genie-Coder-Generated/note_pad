import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:user/domain/entities/user_entity.dart';
import 'package:user/view_models/user_selection_cubit/user_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';

class UserDetailsListItem extends StatelessWidget {
  const UserDetailsListItem({
    super.key,
    required this.user,
  });

  final UserEntity user;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () =>
          context.read<UserSelectionCubit>().selectUser(userEntity: user),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              AppCircleAvatar(imageSource: user.profilePic),

              // Title & Subtitle
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Title
                    Text(
                      user.name ?? 'Name',
                      style: AppTextStyles.titleSmall,
                    ),

                    // Subtitle
                    Text(
                      user.bio ?? 'Bio',
                      style: AppTextStyles.subtitle,
                    ),
                  ],
                ),
              ),

              // Trailing
              Text(
                user.createdAt?.toTimeAgo ?? '',
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
