import 'package:auth/domain/entities/user_role_entity.dart';
import 'package:data_parser/utils/convert_data_type.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_profile_entity.g.dart';
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class UserProfileEntity {
  @JsonKey(
      name: 'id',
      fromJson: ConvertDataType.intToString,
      toJson: ConvertDataType.stringToInt)
  final String? uid;
  final String? email;
  final String? password;
  final String? accessToken;
  final String? refreshToken;
  final List<int>? roles;
  final String? fullName;
  final String? firstName;
  final String? lastName;
  final String? occupation;
  final String? phone;
  final String? language;
  final bool? active;
  final String? archived;
  final DateTime? archivedDate;
  final String? passwordRest;
  final DateTime? passwordRestoredDate;
  final DateTime? lastLoginDate;
  final DateTime? addedDate;
  final DateTime? updatedDate;
  @JsonKey(
      fromJson: ConvertDataType.intToString,
      toJson: ConvertDataType.stringToInt)
  final String? addedByUserId;
  @JsonKey(
      fromJson: ConvertDataType.intToString,
      toJson: ConvertDataType.stringToInt)
  final String? updatedByUserId;
  @JsonKey(
      fromJson: ConvertDataType.intToString,
      toJson: ConvertDataType.stringToInt)
  final String? admin;
  final bool? customerIdExists;
  final bool? isDesktopTracking;
  final bool? isGpsTracking;
  final String? scheme;
  final String? theme;
  final List<UserRoleEntity>? userRoles;

  UserProfileEntity({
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
  });

  factory UserProfileEntity.fromJson(Map<String, dynamic> json) =>
      _$UserProfileEntityFromJson(json);

  Map<String, dynamic> toJson() => _$UserProfileEntityToJson(this);
}
