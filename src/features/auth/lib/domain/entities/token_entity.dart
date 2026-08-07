import 'package:json_annotation/json_annotation.dart';

part 'token_entity.g.dart';
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class TokenEntity {
  final String? accessToken;
  final String? platform;
  final DateTime? createdAt;
  final String? refreshToken;
  final String? expiresIn;

  TokenEntity({
    this.accessToken,
    this.platform,
    this.createdAt,
    this.refreshToken,
    this.expiresIn,
  });

  factory TokenEntity.fromJson(Map<String, dynamic> json) =>
      _$TokenEntityFromJson(json);

  Map<String, dynamic> toJson() => _$TokenEntityToJson(this);
}
