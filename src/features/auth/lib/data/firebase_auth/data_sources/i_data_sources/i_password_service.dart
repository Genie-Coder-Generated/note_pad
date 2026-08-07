abstract class IPasswordService {
  Future<bool> changePassword(String password);

  Future<bool> changePasswordWithOldPassword(
      {required String oldPassword,
      required String newPassword,
      String? email});
}
