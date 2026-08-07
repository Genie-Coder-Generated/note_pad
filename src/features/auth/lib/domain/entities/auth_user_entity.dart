import 'package:auth/domain/entities/token_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'auth_user_entity.g.dart';
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class AuthUserEntity {
  final String? uid;
  final String? name;
  final TokenEntity? token;

  AuthUserEntity({
    this.uid,
    this.name,
    this.token,
  });

  factory AuthUserEntity.fromJson(Map<String, dynamic> json) =>
      _$AuthUserEntityFromJson(json);

  Map<String, dynamic> toJson() => _$AuthUserEntityToJson(this);
}
