import 'package:json_annotation/json_annotation.dart';

part 'user_role_entity.g.dart';
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class UserRoleEntity {
  UserRoleEntity({
    required this.companyId,
    required this.uId,
    required this.roles,
  });

  @JsonKey(name: 'cId')
  final int? companyId;
  final int? uId;
  final List<int>? roles;

  factory UserRoleEntity.fromJson(Map<String, dynamic> json) =>
      _$UserRoleEntityFromJson(json);

  Map<String, dynamic> toJson() => _$UserRoleEntityToJson(this);
}
