import 'package:auth/domain/entities/auth_user_entity.dart';
import 'package:json_annotation/json_annotation.dart';

import 'token_model.dart';

part 'auth_user_model.g.dart';
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class AuthUserModel extends AuthUserEntity {
  @override
  final String? uid;
  @override
  final String? name;
  @override
  final TokenModel? token;

  AuthUserModel({
    this.uid,
    this.name,
    this.token,
  }) : super(uid: uid, name: name, token: token);

  factory AuthUserModel.fromJson(Map<String, dynamic> json) =>
      _$AuthUserModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$AuthUserModelToJson(this);
}
