import 'package:app_constants/app_constants.dart';

class ImagePathConst {
  static const String logoPath = AssetImageConst.logoPath;
  static const String logoPathIntro = AssetImageConst.logoPathIntro;

  static const String login = AssetImageConst.login;
  static const String signup = AssetImageConst.signup;

  static const String defaultUserPicAsset = AssetImageConst.userPic;
  static const String defaultUserPicNetwork =
      'https://static.vecteezy.com/system/resources/thumbnails/025/337/669/small_2x/default-male-avatar-profile-icon-social-media-chatting-online-user-free-vector.jpg';
      
      
  static String userPic(String userId) =>
      'https://hubstarrdevstorage.blob.core.windows.net/hubstarrdevcontainer/profile/$userId/profileImage_thumb.png';


  final String userImageSource =
      "https://t4.ftcdn.net/jpg/03/64/21/11/360_F_364211147_1qgLVxv1Tcq0Ohz3FawUfrtONzz8nq3e.jpg";

  ///Singleton factory
  static final ImagePathConst _instance = ImagePathConst._internal();

  factory ImagePathConst() {
    return _instance;
  }

  ImagePathConst._internal();
}
