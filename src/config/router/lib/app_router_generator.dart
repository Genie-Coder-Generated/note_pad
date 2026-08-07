import 'package:auth/auth.dart';
import 'package:flutter/material.dart';
import 'package:root_land/root_land.dart';
import 'constants/router_path_const.dart';
import 'package:intro/constants/intro_router_path_const.dart';
import 'package:intro/views/screens/intro_screen.dart';
import 'package:user/constants/user_router_path_const.dart';
import 'package:user/views/screens/user_screen.dart';
import 'package:about_us/constants/about_us_router_path_const.dart';
import 'package:about_us/screens/about_us_screen.dart';
import 'package:contact_us/constants/contact_us_router_path_const.dart';
import 'package:contact_us/screens/contact_us_screen.dart';
import 'package:drawer/constants/drawer_router_path_const.dart';
import 'package:drawer/views/screens/user_profile_setting_screen.dart';

import 'package:auth/views/phone_verification/screens/otp_input_screen.dart';


import 'package:user/views/screens/user_details_screen.dart';
import 'package:note/constants/note_router_path_const.dart';

import 'package:note/views/screens/note_screen.dart';
import 'package:note/views/screens/note_details_screen.dart';

class AppRouterGenerator {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      /// ------- root land ---------
      case RouterPathConst.rootLandRoute:
        return MaterialPageRoute(builder: (_) => const RootLandScreen());

      /// ------- intro ---------
      case IntroRouterPathConst.introLandRoute:
        return MaterialPageRoute(builder: (_) => const IntroScreen());

      /// ------- auth ---------
      case AuthRouterPathConst.signUpPageRoute:
        return MaterialPageRoute(builder: (_) => const SignUpScreen());
      case AuthRouterPathConst.signInPageRoute:
        return MaterialPageRoute(builder: (_) => const SignInScreen());

      // case AuthRouterPathConst.resetPasswordRoute:
      //   return MaterialPageRoute(builder: (_) => const ResetPasswordScreen());
      case AuthRouterPathConst.forgetPasswordRoute:
        return MaterialPageRoute(builder: (_) => const ForgetPasswordScreen());
      case AuthRouterPathConst.forgetPasswordLinkSentRoute:
        return MaterialPageRoute(
            builder: (_) => const ForgetPasswordLinkSentScreen());

      case AuthRouterPathConst.otpInputPageRoute:
        final String mobile = settings.arguments as String? ?? "";
        return MaterialPageRoute(
            builder: (_) => OtpInputScreen(mobile: mobile));

      case AuthRouterPathConst.mobileNumberInputPageRoute:
        return MaterialPageRoute(
            builder: (_) => const MobileNumberInputScreen());

      /// -------- Drawer ---------
      case DrawerRouterPathConst.userProfileSettingRoute:
        return MaterialPageRoute(
            builder: (_) => const UserProfileSettingScreen());

      /// ------- Contact Info About Us / Contact Us ---------
      case AboutUsRouterPathConst.aboutUsRoute:
        return MaterialPageRoute(builder: (_) => const AboutUsScreen());
      case ContactUsRouterPathConst.contactUsRoute:
        return MaterialPageRoute(builder: (_) => const ContactUsScreen());

      case RouterPathConst.homePageRoute:
        return MaterialPageRoute(builder: (_) => const HomeScreen());

      /// ----- Todo! add Features Router ------

      case UserRouterPathConst.userScreenRoute:
        return MaterialPageRoute(builder: (_) => const UserScreen());
      case UserRouterPathConst.userDetailsScreenRoute:
        return MaterialPageRoute(builder: (_) => const UserDetailsScreen());

      case NoteRouterPathConst.noteScreenRoute:
        return MaterialPageRoute(builder: (_) => const NoteScreen());
      case NoteRouterPathConst.noteDetailsScreenRoute:
        return MaterialPageRoute(builder: (_) => const NoteDetailsScreen());

      // and so on for other routes
      default:
        return MaterialPageRoute<Widget>(
          builder: (BuildContext context) => Scaffold(
            body: Center(child: Text('${settings.name} Page Not Found')),
          ),
        );
    }
  }

  ///Singleton repository
  static final AppRouterGenerator _instance = AppRouterGenerator._internal();

  factory AppRouterGenerator() {
    return _instance;
  }

  AppRouterGenerator._internal();
}
