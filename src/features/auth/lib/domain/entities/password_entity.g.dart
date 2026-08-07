// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'password_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PasswordEntity _$PasswordEntityFromJson(Map<String, dynamic> json) =>
    PasswordEntity(
      newPassword: json['newPassword'] as String?,
      oldPassword: json['oldPassword'] as String?,
      confirmPassword: json['confirmPassword'] as String?,
      email: json['email'] as String?,
    );

Map<String, dynamic> _$PasswordEntityToJson(PasswordEntity instance) =>
    <String, dynamic>{
      'confirmPassword': ?instance.confirmPassword,
      'newPassword': ?instance.newPassword,
      'oldPassword': ?instance.oldPassword,
      'email': ?instance.email,
    };
