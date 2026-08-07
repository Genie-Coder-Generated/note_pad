class AuthRouterPathConst {
  ///Singleton repository
  static final AuthRouterPathConst _instance = AuthRouterPathConst._internal();

  factory AuthRouterPathConst() {
    return _instance;
  }

  AuthRouterPathConst._internal();


  static const String signUpPageRoute = '/signUpPage';
  static const String signInPageRoute = '/signInPage';
  static const String homePageRoute = '/homePageRoute';
  static const String resetPasswordRoute = '/resetPasswordRoute';
  static const String forgetPasswordRoute = '/forgetPasswordRoute';
  static const String forgetPasswordLinkSentRoute =
      '/forgetPasswordLinkSentRoute';

  static const String mobileNumberInputPageRoute = '/mobileNumberInputPage';
  static const String otpInputPageRoute = '/otpInputPageRoute';

  static const String emailInputPageRoute = '/emailInputPage';
  static const String askToEmailVerifyPageRoute = '/askToEmailVerifyPage';

}

