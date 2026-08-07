// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'auth_user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AuthUserModel _$AuthUserModelFromJson(Map<String, dynamic> json) =>
    AuthUserModel(
      uid: json['uid'] as String?,
      name: json['name'] as String?,
      token: json['token'] == null
          ? null
          : TokenModel.fromJson(json['token'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AuthUserModelToJson(AuthUserModel instance) =>
    <String, dynamic>{
      'uid': ?instance.uid,
      'name': ?instance.name,
      'token': ?instance.token?.toJson(),
    };
