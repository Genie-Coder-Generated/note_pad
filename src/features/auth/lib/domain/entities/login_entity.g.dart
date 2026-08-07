// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'login_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

LoginEntity _$LoginEntityFromJson(Map<String, dynamic> json) => LoginEntity(
  timezone: json['timezone'] as String?,
  email: json['email'] as String,
  password: json['password'] as String,
);

Map<String, dynamic> _$LoginEntityToJson(LoginEntity instance) =>
    <String, dynamic>{
      'email': instance.email,
      'password': instance.password,
      'timezone': ?instance.timezone,
    };
