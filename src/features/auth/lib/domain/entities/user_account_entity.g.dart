// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_account_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserAccountEntity _$UserAccountEntityFromJson(Map<String, dynamic> json) =>
    UserAccountEntity(
      uid: json['uid'] as String?,
      profilePic: json['profilePic'] as String?,
      name: json['name'] as String?,
      email: json['email'] as String?,
      mobile: json['mobile'] as String?,
      isMobileVerified: json['isMobileVerified'] as bool?,
      isEmailVerified: json['isEmailVerified'] as bool?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
      bio: json['bio'] as String?,
    );

Map<String, dynamic> _$UserAccountEntityToJson(UserAccountEntity instance) =>
    <String, dynamic>{
      'uid': ?instance.uid,
      'profilePic': ?instance.profilePic,
      'name': ?instance.name,
      'email': ?instance.email,
      'mobile': ?instance.mobile,
      'isMobileVerified': ?instance.isMobileVerified,
      'isEmailVerified': ?instance.isEmailVerified,
      'createdAt': ?instance.createdAt?.toIso8601String(),
      'updatedAt': ?instance.updatedAt?.toIso8601String(),
      'bio': ?instance.bio,
    };
