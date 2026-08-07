import 'package:auth/auth.dart';
import 'package:auth/data/fire_store_data_sources/i_data_sources/i_user_account_service_fire_store_data_source.dart';
import 'package:auth/data/fire_store_data_sources/user_account_service_fire_store_data_source_impl.dart';
import 'package:auth/data/firebase_auth/data_sources/credential_link_service_firebase_auth_data_source_impl.dart';
import 'package:auth/data/firebase_auth/data_sources/i_data_sources/i_credential_link_service_firebase_auth_data_source.dart';
import 'package:auth/data/firebase_auth/data_sources/i_data_sources/i_phone_auth_update_service_firebase_auth_data_source.dart';
import 'package:auth/data/firebase_auth/data_sources/phone_auth_update_service_firebase_auth_data_source_impl.dart';
import 'package:auth/domain/repositories/forgot_password_repository_impl.dart';
import 'package:auth/domain/repositories/i_repositories/i_forgot_password_repository.dart';
import 'package:auth/domain/repositories/i_repositories/i_password_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerAuthGetItDIFirebaseAuthDataSource() {
  /// ----------------- Auth ------------------
  /// Service

  sl.registerLazySingleton<IUserAccountServiceFireStoreDataSource>(
    () => UserAccountServiceFireStoreDataSourceImpl(
      iFireStoreDbCrudService: sl(),
    ),
  );

  sl.registerLazySingleton<IAuthServiceFirebaseAuthDataSource>(
    () => AuthServiceFirebaseAuthDataSourceImpl(),
  );

  sl.registerLazySingleton<IAuthStateServiceFirebaseAuthDataSource>(
    () => AuthStateServiceFirebaseAuthDataSourceImpl(),
  );

  sl.registerLazySingleton<IAuthUserUpdateServiceFirebaseAuthDataSource>(
    () => AuthUserUpdateServiceFirebaseAuthDataSourceImpl(),
  );

  sl.registerLazySingleton<ICredentialLinkServiceFirebaseAuthDataSource>(
    () => CredentialLinkServiceFirebaseAuthDataSourceImpl(),
  );

  // OTP Verification Service
  sl.registerLazySingleton<IPhoneVerificationServiceFirebaseAuthDataSource>(
    () => PhoneVerificationServiceFirebaseAuthDataSourceImpl(
      iPhoneUpdateServiceFirebaseAuthDataSource: sl(),
      iOtpStateListener: sl(),
    ),
  );

  sl.registerLazySingleton<IOtpStateListenerFirebaseAuthDataSource>(
    () => OtpStateListenerFirebaseAuthDataSourceImpl(
      iPhoneUpdateServiceFirebaseAuthDataSource: sl(),
    ),
  );

  sl.registerLazySingleton<IPhoneUpdateServiceFirebaseAuthDataSource>(
    () => PhoneUpdateServiceFirebaseAuthDataSourceImpl(
      iPhoneAuthServiceFirebaseAuthDataSource: sl(),
      iAuthStateServiceFirebaseAuthDataSource: sl(),
      iUserAccountServiceFireStoreDataSource: sl(),
      iCurrentUserServiceFirebaseAuthDataSource: sl(),
    ),
  );

  sl.registerLazySingleton<IForgotPasswordService>(
    () => ForgotPasswordServiceFirebaseAuthDataSourceImpl(),
  );

  sl.registerLazySingleton<IPasswordService>(
    () => PasswordServiceFirebaseAuthDataSourceImpl(),
  );

  sl.registerLazySingleton<IPhoneAuthUpdateServiceFirebaseAuthDataSource>(
    () => PhoneAuthUpdateServiceFirebaseAuthDataSourceImpl(),
  );

  sl.registerLazySingleton<IEmailVerificationServiceFirebaseAuthDataSource>(
    () => EmailVerificationServiceFirebaseAuthDataSourceImpl(),
  );

  sl.registerLazySingleton<ICurrentUserServiceFirebaseAuthDataSource>(
    () => CurrentUserServiceFirebaseAuthDataSourceImpl(),
  );

  /// Repository
  sl.registerLazySingleton<IAuthRepository>(
    () => AuthRepositoryFirebaseAuthDataSourceImpl(
      iAuthServiceFirebaseAuthDataSource: sl(),
      iAuthUserUpdateServiceFirebaseAuthDataSource: sl(),
      iUserAccountServiceFireStoreDataSource: sl(),
    ),
  );

  sl.registerLazySingleton<IAuthStateRepositoryFirebaseAuthDataSource>(
    () => AuthStateRepositoryFirebaseAuthDataSourceImpl(
      iCurrentUserServiceFirebaseAuthDataSource: sl(),
    ),
  );

  sl.registerLazySingleton<IPhoneVerificationRepository>(
    () => PhoneVerificationRepositoryFirebaseAuthDataSourceImpl(
      iPhoneVerificationService: sl(),
    ),
  );

  sl.registerLazySingleton<IForgotPasswordRepository>(
    () => ForgotPasswordRepositoryImpl(iForgotPasswordService: sl()),
  );

  sl.registerLazySingleton<IPasswordRepository>(
    () => PasswordRepositoryFirebaseAuthDataSourceImpl(iPasswordService: sl()),
  );
  sl.registerLazySingleton<IEmailVerificationRepositoryFirebaseAuthDataSource>(
    () => FirebaseEmailVerificationRepoImpl(
      iAuthStateServiceFirebaseAuthDataSource: sl(),
      iEmailVerificationServiceFirebaseAuthDataSource: sl(),
    ),
  );

  /// Use Cases
  sl.registerLazySingleton<CheckAuthStateChanges>(
    () => CheckAuthStateChanges(sl()),
  );
  sl.registerLazySingleton<GetCurrentAuthUser>(() => GetCurrentAuthUser(sl()));
  sl.registerLazySingleton<VerifyOtpCode>(() => VerifyOtpCode(sl()));
  sl.registerLazySingleton<VerifyPhoneNumber>(() => VerifyPhoneNumber(sl()));
  sl.registerLazySingleton<CheckEmailHasVerified>(
    () => CheckEmailHasVerified(sl()),
  );
  sl.registerLazySingleton<SendEmailVerifyLink>(
    () => SendEmailVerifyLink(sl()),
  );

  /// View-Models
  sl.registerLazySingleton(
    () => AuthCubit(
      // getCurrentAuthUser: sl(),
      checkAuthStateChanges: sl(),
      // logoutAccount: sl(),
    ),
  );

  sl.registerLazySingleton(() => OtpCodeCubit());

  sl.registerLazySingleton(
    () => OtpVerificationCubit(
      verifyOtpCode: sl(),
      loadingCubit: sl(),
      otpCodeCubit: sl(),
    ),
  );

  sl.registerLazySingleton(() => OtpTimerCubit());

  sl.registerLazySingleton(
    () => MobileNumberCubit(verifyPhoneNumber: sl(), loadingCubit: sl()),
  );

  sl.registerLazySingleton(
    () => PhoneVerificationCubit(
      verifyPhoneNumber: sl(),
      loadingCubit: sl(),
      mobileNumberCubit: sl(),
      otpTimerCubit: sl(),
    ),
  );

  sl.registerFactory(
    () => EmailVerificationCheckerCubit(checkEmailHasVerified: sl()),
  );
  sl.registerFactory(
    () => EmailVerificationLinkCubit(sendEmailVerifyLink: sl()),
  );
}
