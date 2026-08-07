import 'package:json_annotation/json_annotation.dart';

import '../../domain/entities/login_entity.dart';

part 'login_model.g.dart';
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class LoginModel extends LoginEntity {
  @override
  final String email;
  @override
  final String password;
  @override
  final String? timezone;

  LoginModel({
    this.timezone,
    required this.email,
    required this.password,
  }) : super(
          email: email,
          password: password,
          timezone: timezone,
        );

  factory LoginModel.fromJson(Map<String, dynamic> json) =>
      _$LoginModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$LoginModelToJson(this);
}
