import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/password_entity.dart';

part 'password_model.g.dart';

// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class PasswordModel extends PasswordEntity {
  PasswordModel({
    super.newPassword,
    super.oldPassword,
    super.confirmPassword,
  });

  factory PasswordModel.fromJson(Map<String, dynamic> json) =>
      _$PasswordModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$PasswordModelToJson(this);
}
