// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_user_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CurrentUserEntity _$CurrentUserEntityFromJson(Map<String, dynamic> json) =>
    CurrentUserEntity(
      uid: json['uid'] as String?,
      name: json['name'] as String?,
      email: json['email'] as String?,
      mobile: json['mobile'] as String?,
      avatarUrl: json['avatarUrl'] as String?,
      tokenModel: json['tokenModel'] == null
          ? null
          : TokenEntity.fromJson(json['tokenModel'] as Map<String, dynamic>),
      emailVerified: json['emailVerified'] as bool? ?? false,
      isPhoneVerified: json['isPhoneVerified'] as bool? ?? false,
    );

Map<String, dynamic> _$CurrentUserEntityToJson(CurrentUserEntity instance) =>
    <String, dynamic>{
      'uid': ?instance.uid,
      'name': ?instance.name,
      'email': ?instance.email,
      'mobile': ?instance.mobile,
      'avatarUrl': ?instance.avatarUrl,
      'tokenModel': ?instance.tokenModel?.toJson(),
      'emailVerified': instance.emailVerified,
      'isPhoneVerified': instance.isPhoneVerified,
    };
