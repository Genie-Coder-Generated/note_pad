abstract class IPhoneVerificationServiceFirebaseAuthDataSource {
  Future<void> verifyPhoneNumber({required String phoneNumber});

  Future<bool> verifyOtpCode({required String otpCode, String? verificationId});
}
