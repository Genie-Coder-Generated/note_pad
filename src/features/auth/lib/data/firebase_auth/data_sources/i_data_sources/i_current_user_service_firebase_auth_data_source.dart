import 'package:auth/auth.dart';

abstract class ICurrentUserServiceFirebaseAuthDataSource {
  // monitoring changes in the user's authentication state
  Stream<CurrentUserModel?> onCurrentUserStateChanged();

  CurrentUserModel? get currentUser;
}
