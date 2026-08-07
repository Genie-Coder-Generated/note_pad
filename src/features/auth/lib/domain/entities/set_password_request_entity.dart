import 'package:json_annotation/json_annotation.dart';

part 'set_password_request_entity.g.dart';
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SetPasswordRequestEntity {
  final int? userId;
  final int? companyId;
  final String? email;
  final String? fullName;
  final String? newPassword;
  final String? confirmPassword;
  final String? passwordResetGuid;

  SetPasswordRequestEntity({
    this.userId,
    this.companyId,
    this.email,
    this.fullName,
    this.newPassword,
    this.confirmPassword,
    this.passwordResetGuid,
  });

  factory SetPasswordRequestEntity.fromJson(Map<String, dynamic> json) =>
      _$SetPasswordRequestEntityFromJson(json);

  Map<String, dynamic> toJson() => _$SetPasswordRequestEntityToJson(this);
}
