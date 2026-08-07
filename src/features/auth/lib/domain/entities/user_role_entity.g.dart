// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_role_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

UserRoleEntity _$UserRoleEntityFromJson(Map<String, dynamic> json) =>
    UserRoleEntity(
      companyId: (json['cId'] as num?)?.toInt(),
      uId: (json['uId'] as num?)?.toInt(),
      roles: (json['roles'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList(),
    );

Map<String, dynamic> _$UserRoleEntityToJson(UserRoleEntity instance) =>
    <String, dynamic>{
      'cId': ?instance.companyId,
      'uId': ?instance.uId,
      'roles': ?instance.roles,
    };
