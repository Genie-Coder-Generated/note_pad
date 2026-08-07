import 'package:auth/data/models/token_model.dart';
import 'package:auth/domain/entities/current_user_entity.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:json_annotation/json_annotation.dart';

part 'current_user_model.g.dart';

// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class CurrentUserModel extends CurrentUserEntity {
  CurrentUserModel({
    super.uid,
    super.name,
    super.email,
    super.mobile,
    super.avatarUrl,
    super.tokenModel,
    super.emailVerified = false,
    super.isPhoneVerified = false,
  });

  factory CurrentUserModel.fromJson(Map<String, dynamic> json) =>
      _$CurrentUserModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$CurrentUserModelToJson(this);

  factory CurrentUserModel.fromFirebaseUser(User user) {
    debugPrint(
      'CurrentUserModel | fromFirebaseUser | user: ${user.toString()}',
    );
    return CurrentUserModel(
      uid: user.uid,
      name: user.displayName,
      email: user.email,
      mobile: user.phoneNumber,
      avatarUrl: user.photoURL,
      emailVerified: user.emailVerified,
      isPhoneVerified: user.phoneNumber?.isNotEmpty ?? false,
    );
  }
}
