import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:user/views/widgets/create_user_float_btn.dart';

import 'package:user/views/widgets/user_app_bar.dart';

import 'package:user/views/widgets/user_list_loader.dart';

class UserScreen extends StatelessWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const UserAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const UserListLoader(),
      ),
      floatingActionButton: const CreateUserFloatBtn(),
    );
  }
}
