import 'package:auth/domain/entities/token_entity.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:json_annotation/json_annotation.dart';

part 'token_model.g.dart';

// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class TokenModel extends TokenEntity {
  @override
  final String? accessToken;
  @override
  final String? platform;
  @override
  final DateTime? createdAt;
  @override
  String? refreshToken;
  @override
  String? expiresIn;

  TokenModel({
    this.accessToken,
    this.platform,
    this.createdAt,
    this.refreshToken,
    this.expiresIn,
  }) : super(
          accessToken: accessToken,
          platform: platform,
          createdAt: createdAt,
          refreshToken: refreshToken,
          expiresIn: expiresIn,
        );

  factory TokenModel.fromJson(Map<String, dynamic> json) =>
      _$TokenModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$TokenModelToJson(this);

  factory TokenModel.fromFirebaseUser(UserCredential userCredential) {
    return TokenModel(
        accessToken: userCredential.credential?.accessToken,
        refreshToken: userCredential.user?.refreshToken);
  }
}
