class RouterPathConst {
  ///Singleton repository
  static final RouterPathConst _instance = RouterPathConst._internal();

  factory RouterPathConst() {
    return _instance;
  }

  RouterPathConst._internal();

  static const String rootLandRoute = '/';
  static const String homePageRoute = '/homePageRoute';

  /// ----- Todo! add Screens Router Path ------
}
