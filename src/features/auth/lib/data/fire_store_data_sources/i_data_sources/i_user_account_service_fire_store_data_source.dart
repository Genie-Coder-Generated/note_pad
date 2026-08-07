import 'package:auth/data/models/user_account_model.dart';
import 'package:auth/domain/entities/user_account_entity.dart';

abstract class IUserAccountServiceFireStoreDataSource {
  Future<String?> setUserAccount({required UserAccountModel user});

  Future<bool> updateUserAccount({required UserAccountModel user});

  Future<bool> deleteUserAccount({required String userId});

  Future<UserAccountEntity?> getUserAccount({required String userId});

  Stream<List<UserAccountEntity>>? getStreamAllUserAccounts();
}
