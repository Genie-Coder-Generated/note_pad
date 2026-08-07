import 'dart:convert';

import 'package:auth/domain/entities/current_user_entity.dart';
import 'package:flutter/foundation.dart';
import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:drawer/constants/drawer_keys.dart';

class CurrentUserHydratedCubit extends HydratedCubit<CurrentUserEntity?> {
  CurrentUserHydratedCubit() : super(null);

  final storage = HydratedBloc.storage;

  void updateUser(CurrentUserEntity? user) {
    emit(user);
  }

  final String currentUserInfo = DrawerKeys.currentUserInfo;

  @override
  CurrentUserEntity? fromJson(Map<String, dynamic> json) {
    if (json.containsKey(currentUserInfo)) {
      final userJson = storage.read(currentUserInfo);

      if (userJson != null) {
        try {
          // Convert currentUserJson Map to String before decoding
          final currentUserJsonString = jsonEncode(userJson);
          return CurrentUserEntity.fromJson(jsonDecode(currentUserJsonString));
        } catch (e) {
          debugPrint(
              'CurrentUserHydratedCubit | fromJson | Error parsing user data: $e');
        }
      }
    }
    return null;
  }

  @override
  Map<String, dynamic>? toJson(CurrentUserEntity? state) {
    return {currentUserInfo: state?.toJson()};
  }
}
