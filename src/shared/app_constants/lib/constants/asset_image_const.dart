class AssetImageConst {
  static const String logoPath = 'assets/images/app_logo.png';
  static const String drawerLogoPath = 'assets/images/drawer_logo.png';
  static const String logoPathIntro = 'assets/images/app_logo.png';

  static const String login = "assets/images/auth/login.png";
  static const String signup = "assets/images/auth/signup.png";
  static const String verify = "assets/images/auth/verify.png";
  static const String userPic = "assets/images/profile/profile_pic.jpeg";

  ///Singleton factory
  static final AssetImageConst _instance = AssetImageConst._internal();

  factory AssetImageConst() {
    return _instance;
  }

  AssetImageConst._internal();
}
