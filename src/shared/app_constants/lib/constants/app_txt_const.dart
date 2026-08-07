class AppTxtConst {
  ///Singleton factory
  static final AppTxtConst _instance = AppTxtConst._internal();

  factory AppTxtConst() {
    return _instance;
  }

  AppTxtConst._internal();

  // ......... Error Messages ..........
  static const String opsSomeThingWrong = 'Ops! Something Wrong';
}
