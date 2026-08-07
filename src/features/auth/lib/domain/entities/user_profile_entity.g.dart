// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_profile_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserProfileEntity _$UserProfileEntityFromJson(Map<String, dynamic> json) =>
    UserProfileEntity(
      uid: ConvertDataType.intToString((json['id'] as num?)?.toInt()),
      email: json['email'] as String?,
      password: json['password'] as String?,
      accessToken: json['accessToken'] as String?,
      refreshToken: json['refreshToken'] as String?,
      roles: (json['roles'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
      fullName: json['fullName'] as String?,
      firstName: json['firstName'] as String?,
      lastName: json['lastName'] as String?,
      occupation: json['occupation'] as String?,
      phone: json['phone'] as String?,
      language: json['language'] as String?,
      active: json['active'] as bool?,
      archived: json['archived'] as String?,
      archivedDate: json['archivedDate'] == null
          ? null
          : DateTime.parse(json['archivedDate'] as String),
      passwordRest: json['passwordRest'] as String?,
      passwordRestoredDate: json['passwordRestoredDate'] == null
          ? null
          : DateTime.parse(json['passwordRestoredDate'] as String),
      lastLoginDate: json['lastLoginDate'] == null
          ? null
          : DateTime.parse(json['lastLoginDate'] as String),
      addedDate: json['addedDate'] == null
          ? null
          : DateTime.parse(json['addedDate'] as String),
      updatedDate: json['updatedDate'] == null
          ? null
          : DateTime.parse(json['updatedDate'] as String),
      addedByUserId: ConvertDataType.intToString(
        (json['addedByUserId'] as num?)?.toInt(),
      ),
      updatedByUserId: ConvertDataType.intToString(
        (json['updatedByUserId'] as num?)?.toInt(),
      ),
      admin: ConvertDataType.intToString((json['admin'] as num?)?.toInt()),
      customerIdExists: json['customerIdExists'] as bool?,
      isDesktopTracking: json['isDesktopTracking'] as bool?,
      isGpsTracking: json['isGpsTracking'] as bool?,
      scheme: json['scheme'] as String?,
      theme: json['theme'] as String?,
      userRoles: (json['userRoles'] as List<dynamic>?)
          ?.map((e) => UserRoleEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$UserProfileEntityToJson(UserProfileEntity instance) =>
    <String, dynamic>{
      'id': ConvertDataType.stringToInt(instance.uid),
      'email': ?instance.email,
      'password': ?instance.password,
      'accessToken': ?instance.accessToken,
      'refreshToken': ?instance.refreshToken,
      'roles': ?instance.roles,
      'fullName': ?instance.fullName,
      'firstName': ?instance.firstName,
      'lastName': ?instance.lastName,
      'occupation': ?instance.occupation,
      'phone': ?instance.phone,
      'language': ?instance.language,
      'active': ?instance.active,
      'archived': ?instance.archived,
      'archivedDate': ?instance.archivedDate?.toIso8601String(),
      'passwordRest': ?instance.passwordRest,
      'passwordRestoredDate': ?instance.passwordRestoredDate?.toIso8601String(),
      'lastLoginDate': ?instance.lastLoginDate?.toIso8601String(),
      'addedDate': ?instance.addedDate?.toIso8601String(),
      'updatedDate': ?instance.updatedDate?.toIso8601String(),
      'addedByUserId': ConvertDataType.stringToInt(instance.addedByUserId),
      'updatedByUserId': ConvertDataType.stringToInt(instance.updatedByUserId),
      'admin': ConvertDataType.stringToInt(instance.admin),
      'customerIdExists': ?instance.customerIdExists,
      'isDesktopTracking': ?instance.isDesktopTracking,
      'isGpsTracking': ?instance.isGpsTracking,
      'scheme': ?instance.scheme,
      'theme': ?instance.theme,
      'userRoles': ?instance.userRoles?.map((e) => e.toJson()).toList(),
    };
