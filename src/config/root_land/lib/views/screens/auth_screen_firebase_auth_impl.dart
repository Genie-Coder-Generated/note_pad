import 'package:auth/auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'home_screen.dart';

class AuthScreenFirebaseAuthImpl extends StatelessWidget {
  const AuthScreenFirebaseAuthImpl({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      bloc: context.read<AuthCubit>()..checkAuthStatus(),
      buildWhen: (current, previous) => current != previous,
      builder: (context, state) {
        if (state is AuthLoading) {
          // Loading state
          return const CircularProgressIndicator();
        } else if (state is Authenticated) {
          // Authenticated state
          debugPrint(
              'AuthScreenFirebaseAuthImpl | build | CurrentUser: ${state.user.uid}');
          return const HomeScreen();
        } else if (state is EmailUnverified) {
          // send email verification link
          context
              .read<EmailVerificationLinkCubit>()
              .sendEmailVerificationLink();
          return const EmailVerificationAskingScreen();
        } else if (state is PhoneUnverified) {
          return const MobileNumberInputScreen();
        } else if (state is Unauthenticated) {
          // Unauthenticated state
          return const SignInScreen();
        } else if (state is AuthLoadingFailure) {
          debugPrint(
              'AuthScreenFirebaseAuthImpl | build | error: ${state.message}');
          // Handle other states if needed
          return const SignInScreen();
        } else {
          debugPrint(
              'AuthScreenFirebaseAuthImpl | build | state: ${state.toString()}');
          // Handle other states if needed
          return const SignInScreen();
        }
      },
    );
  }
}
