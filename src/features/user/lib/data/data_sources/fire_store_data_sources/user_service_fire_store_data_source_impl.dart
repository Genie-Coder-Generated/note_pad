import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:user/constants/user_fire_store_path_const.dart';
import 'i_data_sources/i_user_service_fire_store_data_source.dart';

import '../../../domain/entities/user_entity.dart';
import '../../models/user_model.dart';

class UserServiceFireStoreDataSourceImpl
    implements IUserServiceFireStoreDataSource {
  UserServiceFireStoreDataSourceImpl({required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveUser({
    required UserModel user,
  }) async {
    try {
      final String collectionPath = UserFireStorePathConst.userCollection;

      final String? userId = await iFireStoreDbCrudService.saveDocument(
        data: user.toJson(),
        collectionPath: collectionPath,
        successTxt: 'User Saved Successfully',
      );
      debugPrint(
          'UserServiceFireStoreDataSourceImpl | saveUser | userId: $userId');

      if (userId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: UserModel(uid: userId).toJson(),
          collectionPath: collectionPath,
          id: userId,
        );
        return userId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'UserServiceFireStoreDataSourceImpl | saveUser | Error saving User: $e');
      return null;
    }
  }

  @override
  Future<bool> updateUser({
    required UserModel user,
  }) async {
    try {
      final String? userId = user.uid;

      if (userId != null) {
        final String collectionPath = UserFireStorePathConst.userCollection;

        return await iFireStoreDbCrudService.updateDocument(
          data: user.toJson(),
          collectionPath: collectionPath,
          id: userId,
          successTxt: 'User updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'UserServiceFireStoreDataSourceImpl | updateUser | Error updating User: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteUser({
    required String userId,
  }) async {
    try {
      final String collectionPath = UserFireStorePathConst.userCollection;

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: userId,
        successTxt: 'User deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'UserServiceFireStoreDataSourceImpl | deleteUser | Error deleting User: $e');
      return false;
    }
  }

  @override
  Future<UserEntity?> getUser({
    required String userId,
  }) async {
    try {
      final String collectionPath = UserFireStorePathConst.userById(
        userId: userId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: userId);

      return json != null ? UserModel.fromJson(json) : null;
    } catch (e) {
      debugPrint('UserServiceFireStoreDataSourceImpl | getUser | error: $e');
      return null;
    }
  }

  @override
  Stream<List<UserEntity>>? getStreamAllUsers() {
    try {
      final String collectionPath = UserFireStorePathConst.userCollection;

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream((json) => UserModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'UserServiceFireStoreDataSourceImpl | getStreamAllUsers | error: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
