// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'set_password_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SetPasswordRequestModel _$SetPasswordRequestModelFromJson(
  Map<String, dynamic> json,
) => SetPasswordRequestModel(
  userId: (json['userId'] as num?)?.toInt(),
  companyId: (json['companyId'] as num?)?.toInt(),
  email: json['email'] as String?,
  fullName: json['fullName'] as String?,
  newPassword: json['newPassword'] as String?,
  confirmPassword: json['confirmPassword'] as String?,
  passwordResetGuid: json['passwordResetGuid'] as String?,
);

Map<String, dynamic> _$SetPasswordRequestModelToJson(
  SetPasswordRequestModel instance,
) => <String, dynamic>{
  'userId': ?instance.userId,
  'companyId': ?instance.companyId,
  'email': ?instance.email,
  'fullName': ?instance.fullName,
  'newPassword': ?instance.newPassword,
  'confirmPassword': ?instance.confirmPassword,
  'passwordResetGuid': ?instance.passwordResetGuid,
};
