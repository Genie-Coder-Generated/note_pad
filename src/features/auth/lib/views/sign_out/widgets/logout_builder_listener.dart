import 'package:auth/auth.dart';
import 'package:auth/views/sign_out/widgets/logout_list_tile.dart';
import 'package:drawer/view_models/current_user_hydrated_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LogoutBuilder extends StatelessWidget {
  const LogoutBuilder({super.key, this.iconColor, this.child, this.textStyle});

  @override
  final Color? iconColor;
  final TextStyle? textStyle;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return BlocListener<LogoutCubit, LogoutState>(
      listener: (context, state) async {
        if (state is LogoutSuccess) {
          // context.read<AuthHydratedCubit>().unAuthenticated();
          context.read<CurrentUserHydratedCubit>().updateUser(null);
        }
      },
      child: child ??
          LogoutListTile(
            iconColor: iconColor,
            textStyle: textStyle,
          ),
    );
  }
}
