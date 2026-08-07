import 'package:auth/domain/entities/user_role_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'user_role_model.g.dart';
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class UserRoleModel extends UserRoleEntity {
  UserRoleModel({
    required this.companyId,
    required this.uId,
    required this.roles,
  }) : super(
          companyId: companyId,
          uId: uId,
          roles: roles,
        );

  @override
  @JsonKey(name: 'cId')
  final int? companyId;
  @override
  final int? uId;
  @override
  final List<int>? roles;

  factory UserRoleModel.fromJson(Map<String, dynamic> json) =>
      _$UserRoleModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$UserRoleModelToJson(this);
}
