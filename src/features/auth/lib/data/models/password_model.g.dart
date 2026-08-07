// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'password_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PasswordModel _$PasswordModelFromJson(Map<String, dynamic> json) =>
    PasswordModel(
      newPassword: json['newPassword'] as String?,
      oldPassword: json['oldPassword'] as String?,
      confirmPassword: json['confirmPassword'] as String?,
    );

Map<String, dynamic> _$PasswordModelToJson(PasswordModel instance) =>
    <String, dynamic>{
      'confirmPassword': ?instance.confirmPassword,
      'newPassword': ?instance.newPassword,
      'oldPassword': ?instance.oldPassword,
    };
