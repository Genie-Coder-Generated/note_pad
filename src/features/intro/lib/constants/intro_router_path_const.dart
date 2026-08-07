class IntroRouterPathConst {
  ///Singleton repository
  static final IntroRouterPathConst _instance = IntroRouterPathConst._internal();

  factory IntroRouterPathConst() {
    return _instance;
  }

  IntroRouterPathConst._internal();

  static const String introLandRoute = '/introLandRoute';
  }
