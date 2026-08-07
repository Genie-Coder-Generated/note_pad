// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_user_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AuthUserEntity _$AuthUserEntityFromJson(Map<String, dynamic> json) =>
    AuthUserEntity(
      uid: json['uid'] as String?,
      name: json['name'] as String?,
      token: json['token'] == null
          ? null
          : TokenEntity.fromJson(json['token'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AuthUserEntityToJson(AuthUserEntity instance) =>
    <String, dynamic>{
      'uid': ?instance.uid,
      'name': ?instance.name,
      'token': ?instance.token?.toJson(),
    };
