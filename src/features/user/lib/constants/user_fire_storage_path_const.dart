class UserFireStoragePathConst {
  static String userCollection = 'users';

  static String userById({required String userId}) => '$userCollection/$userId';
}
