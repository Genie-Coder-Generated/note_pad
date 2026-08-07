import 'package:json_annotation/json_annotation.dart';

part 'password_entity.g.dart';

// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class PasswordEntity {
  final String? confirmPassword;
  final String? newPassword;
  final String? oldPassword;
  final String? email;

  PasswordEntity({
    this.newPassword,
    this.oldPassword,
    this.confirmPassword,
    this.email,
  });

  factory PasswordEntity.fromJson(Map<String, dynamic> json) =>
      _$PasswordEntityFromJson(json);

  Map<String, dynamic> toJson() => _$PasswordEntityToJson(this);
}
