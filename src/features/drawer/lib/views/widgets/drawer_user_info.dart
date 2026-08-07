import 'package:app_style/app_style.dart';
import 'package:auth/domain/entities/current_user_entity.dart';
import 'package:drawer/constants/drawer_img_path_const.dart';
import 'package:drawer/view_models/current_user_hydrated_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';

class DrawerUserInfo extends StatelessWidget {
  const DrawerUserInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CurrentUserHydratedCubit, CurrentUserEntity?>(
      builder: (context, user) {
        final String name = user?.name ?? "Shohidul Islam";
        final String email = user?.email ?? "shoikat@gmail.com";
        final String url = user?.avatarUrl ?? DrawerImagePathConst.fakeProfilePic;

        return Row(
          spacing: 12,
          children: [
            AppCircleAvatar(
              imageSource: url ?? DrawerImagePathConst.defaultProfilePicAsset,
              radius: 35,
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 2,
                children: [
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.titleSmallLight.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Text(
                    email,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.subtitleSmallWhite
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
