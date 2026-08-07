// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserModel _$UserModelFromJson(Map<String, dynamic> json) => UserModel(
  uid: json['uid'] as String?,
  profilePic: json['profilePic'] as String?,
  name: json['name'] as String?,
  email: json['email'] as String?,
  mobile: json['mobile'] as String?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  bio: json['bio'] as String?,
);

Map<String, dynamic> _$UserModelToJson(UserModel instance) => <String, dynamic>{
  'uid': ?instance.uid,
  'profilePic': ?instance.profilePic,
  'name': ?instance.name,
  'email': ?instance.email,
  'mobile': ?instance.mobile,
  'createdAt': ?instance.createdAt?.toIso8601String(),
  'bio': ?instance.bio,
};
