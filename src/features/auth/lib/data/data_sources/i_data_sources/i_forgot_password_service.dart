import 'package:auth/data/models/forgot_password_request_model.dart';

abstract class IForgotPasswordService {
  // request to Change password when forgot password
  Future<bool> sendForgotPasswordRequest(
      ForgotPasswordRequestModel forgotPasswordRequestModel);
}
