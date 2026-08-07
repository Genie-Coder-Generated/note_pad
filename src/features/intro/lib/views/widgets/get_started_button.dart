import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intro/view_models/intro_hydrated_cubit/intro_hydrated_cubit.dart';

import 'package:reusable_button/reusable_button.dart';

import '../../constants/intro_txt_const.dart';

class GetStartedButton extends StatelessWidget {
  const GetStartedButton({super.key});

  @override
  Widget build(BuildContext context) {
    return AppButton(
      onPressed: () =>
          context.read<IntroHydratedCubit>().saveIntroReviewStatus(),
      title: IntroTxtConst.getStarted,
      bgColor: Theme.of(context).colorScheme.primary,
      txtColor: Colors.white,
      disableTouchWhenLoading: false,
      loading: false,
    );
  }
}
