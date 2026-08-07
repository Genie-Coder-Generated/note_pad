// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'forgot_password_request_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ForgotPasswordRequestEntity _$ForgotPasswordRequestEntityFromJson(
  Map<String, dynamic> json,
) => ForgotPasswordRequestEntity(
  email: json['email'] as String?,
  message: json['message'] as String?,
);

Map<String, dynamic> _$ForgotPasswordRequestEntityToJson(
  ForgotPasswordRequestEntity instance,
) => <String, dynamic>{'email': ?instance.email, 'message': ?instance.message};
