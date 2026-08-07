import 'package:json_annotation/json_annotation.dart';

part 'forgot_password_request_entity.g.dart';
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ForgotPasswordRequestEntity {
  final String? email;
  final String? message;

  ForgotPasswordRequestEntity({
    this.email,
    this.message,
  });

  factory ForgotPasswordRequestEntity.fromJson(Map<String, dynamic> json) =>
      _$ForgotPasswordRequestEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ForgotPasswordRequestEntityToJson(this);
}
