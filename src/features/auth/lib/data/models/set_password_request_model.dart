import 'package:auth/domain/entities/set_password_request_entity.dart';
import 'package:json_annotation/json_annotation.dart';

part 'set_password_request_model.g.dart';
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SetPasswordRequestModel extends SetPasswordRequestEntity {
  @override
  final int? userId;
  @override
  final int? companyId;
  @override
  final String? email;
  @override
  final String? fullName;
  @override
  final String? newPassword;
  @override
  final String? confirmPassword;
  @override
  final String? passwordResetGuid;

  SetPasswordRequestModel({
    this.userId,
    this.companyId,
    this.email,
    this.fullName,
    this.newPassword,
    this.confirmPassword,
    this.passwordResetGuid,
  }) : super(
          userId: userId,
          companyId: companyId,
          email: email,
          fullName: fullName,
          newPassword: newPassword,
          confirmPassword: confirmPassword,
          passwordResetGuid: passwordResetGuid,
        );

  factory SetPasswordRequestModel.fromJson(Map<String, dynamic> json) =>
      _$SetPasswordRequestModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$SetPasswordRequestModelToJson(this);
}
