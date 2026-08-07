import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intro/intro.dart';

import 'auth_screen_firebase_auth_impl.dart';

class RootLandScreen extends StatelessWidget {
  const RootLandScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<IntroHydratedCubit, bool>(
      builder: (BuildContext context, bool isIntroReviewed) {
        return isIntroReviewed
            ? const AuthScreenFirebaseAuthImpl()
            : const IntroScreen();
      },
    );
  }
}
