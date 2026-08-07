import 'package:auth/constants/user_account_fire_store_path_const.dart';
import 'package:auth/data/models/user_account_model.dart';
import 'package:auth/domain/entities/user_account_entity.dart';
import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';

import 'i_data_sources/i_user_account_service_fire_store_data_source.dart';

class UserAccountServiceFireStoreDataSourceImpl
    implements IUserAccountServiceFireStoreDataSource {
  UserAccountServiceFireStoreDataSourceImpl({
    required this.iFireStoreDbCrudService,
  });

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> setUserAccount({required UserAccountModel user}) async {
    try {
      final String? userId = user.uid;

      if (userId != null) {
        final String collectionPath =
            UserAccountFireStorePathConst.userCollection;

        final bool hasSaved = await iFireStoreDbCrudService.setDocument(
          id: userId,
          data: user.toJson(),
          collectionPath: collectionPath,
          merge: true,
          successTxt: 'UserAccount Saved Successfully',
        );

        debugPrint(
          'UserAccountServiceFireStoreDataSourceImpl | setUserAccount | hasSaved: $hasSaved userId: $userId',
        );

        return hasSaved ? userId : null;
      }
      return null;
    } catch (e) {
      debugPrint(
        'UserAccountServiceFireStoreDataSourceImpl | setUserAccount | Error saving UserAccount: $e',
      );
      return null;
    }
  }

  @override
  Future<bool> updateUserAccount({required UserAccountModel user}) async {
    try {
      final String? userId = user.uid;

      if (userId != null) {
        final String collectionPath =
            UserAccountFireStorePathConst.userCollection;

        return await iFireStoreDbCrudService.updateDocument(
          data: user.toJson(),
          collectionPath: collectionPath,
          id: userId,
          successTxt: 'UserAccount updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
        'UserAccountServiceFireStoreDataSourceImpl | updateUserAccount | Error updating UserAccount: $e',
      );
      return false;
    }
  }

  @override
  Future<bool> deleteUserAccount({required String userId}) async {
    try {
      final String collectionPath =
          UserAccountFireStorePathConst.userCollection;

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: userId,
        successTxt: 'UserAccount deleted successfully',
      );
    } catch (e) {
      debugPrint(
        'UserAccountServiceFireStoreDataSourceImpl | deleteUserAccount | Error deleting UserAccount: $e',
      );
      return false;
    }
  }

  @override
  Future<UserAccountEntity?> getUserAccount({required String userId}) async {
    try {
      final String collectionPath = UserAccountFireStorePathConst.userById(
        userId: userId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: userId);

      return json != null ? UserAccountModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
        'UserAccountServiceFireStoreDataSourceImpl | getUserAccount | error: $e',
      );
      return null;
    }
  }

  @override
  Stream<List<UserAccountEntity>>? getStreamAllUserAccounts() {
    try {
      final String collectionPath =
          UserAccountFireStorePathConst.userCollection;

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream(
            (json) => UserAccountModel.fromJson(json),
          );
    } catch (e) {
      debugPrint(
        'UserAccountServiceFireStoreDataSourceImpl | getStreamAllUserAccounts | error: $e',
      );
      return null;
    }
  }

  // ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
    QueryParameter(type: QueryType.limit, field: 'limit', value: 20),
  ];
}
