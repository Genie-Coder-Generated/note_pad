// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'token_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

TokenModel _$TokenModelFromJson(Map<String, dynamic> json) => TokenModel(
  accessToken: json['accessToken'] as String?,
  platform: json['platform'] as String?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  refreshToken: json['refreshToken'] as String?,
  expiresIn: json['expiresIn'] as String?,
);

Map<String, dynamic> _$TokenModelToJson(TokenModel instance) =>
    <String, dynamic>{
      'accessToken': ?instance.accessToken,
      'platform': ?instance.platform,
      'createdAt': ?instance.createdAt?.toIso8601String(),
      'refreshToken': ?instance.refreshToken,
      'expiresIn': ?instance.expiresIn,
    };
