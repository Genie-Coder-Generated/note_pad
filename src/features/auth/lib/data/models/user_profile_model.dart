import 'package:auth/data/models/user_role_model.dart';
import 'package:data_parser/utils/convert_data_type.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/user_profile_entity.dart';

part 'user_profile_model.g.dart';

// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class UserProfileModel extends UserProfileEntity {
  @override
  final String? uid;
  @override
  final String? email;
  @override
  final String? password;
  @override
  final String? accessToken;
  @override
  final String? refreshToken;
  @override
  final List<int>? roles;
  @override
  final String? fullName;
  @override
  final String? firstName;
  @override
  final String? lastName;
  @override
  final String? occupation;
  @override
  final String? phone;
  @override
  final String? language;
  @override
  final bool? active;
  @override
  final String? archived;
  @override
  final DateTime? archivedDate;
  @override
  final String? passwordRest;
  @override
  final DateTime? passwordRestoredDate;
  @override
  final DateTime? lastLoginDate;
  @override
  final DateTime? addedDate;
  @override
  final DateTime? updatedDate;
  @override
  @JsonKey(
      fromJson: ConvertDataType.intToString,
      toJson: ConvertDataType.stringToInt)
  final String? addedByUserId;
  @override
  @JsonKey(
      fromJson: ConvertDataType.intToString,
      toJson: ConvertDataType.stringToInt)
  final String? updatedByUserId;
  @override
  @JsonKey(
      fromJson: ConvertDataType.intToString,
      toJson: ConvertDataType.stringToInt)
  final String? admin;
  @override
  final bool? customerIdExists;
  @override
  final bool? isDesktopTracking;
  @override
  final bool? isGpsTracking;
  @override
  final String? scheme;
  @override
  final String? theme;
  @override
  final List<UserRoleModel>? userRoles;
  

  UserProfileModel({
    this.uid,
    this.email,
    this.password,
    this.accessToken,
    this.refreshToken,
    this.roles,
    this.fullName,
    this.firstName,
    this.lastName,
    this.occupation,
    this.phone,
    this.language,
    this.active,
    this.archived,
    this.archivedDate,
    this.passwordRest,
    this.passwordRestoredDate,
    this.lastLoginDate,
    this.addedDate,
    this.updatedDate,
    this.addedByUserId,
    this.updatedByUserId,
    this.admin,
    this.customerIdExists,
    this.isDesktopTracking,
    this.isGpsTracking,
    this.scheme,
    this.theme,
    this.userRoles,
  }) : super(
          uid: uid,
          email: email,
          password: password,
          accessToken: accessToken,
          refreshToken: refreshToken,
          roles: roles,
          fullName: fullName,
          firstName: firstName,
          lastName: lastName,
          occupation: occupation,
          phone: phone,
          language: language,
          active: active,
          archived: archived,
          archivedDate: archivedDate,
          passwordRest: passwordRest,
          passwordRestoredDate: passwordRestoredDate,
          lastLoginDate: lastLoginDate,
          addedDate: addedDate,
          updatedDate: updatedDate,
          addedByUserId: addedByUserId,
          updatedByUserId: updatedByUserId,
          admin: admin,
          customerIdExists: customerIdExists,
          isDesktopTracking: isDesktopTracking,
          isGpsTracking: isGpsTracking,
          scheme: scheme,
          theme: theme,
          userRoles: userRoles,
          
        );

  factory UserProfileModel.fromJson(Map<String, dynamic> json) =>
      _$UserProfileModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$UserProfileModelToJson(this);
}
