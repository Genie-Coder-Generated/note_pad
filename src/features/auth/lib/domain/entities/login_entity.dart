import 'package:json_annotation/json_annotation.dart';

part 'login_entity.g.dart';
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class LoginEntity {
  final String email;
  final String password;
  final String? timezone;

  LoginEntity({
    this.timezone,
    required this.email,
    required this.password,
  });

  factory LoginEntity.fromJson(Map<String, dynamic> json) =>
      _$LoginEntityFromJson(json);

  Map<String, dynamic> toJson() => _$LoginEntityToJson(this);
}
